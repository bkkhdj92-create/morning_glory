# -*- coding: utf-8 -*-
"""Tests hors-ligne des scripts d'import (aucun accès réseau : les réponses d'API sont simulées).
Lancer :  python3 -I scripts/tests/test_imports.py     (PostgreSQL local requis ; base temporaire créée puis supprimée)
"""
import glob
import os
import re
import subprocess
import sys
import tempfile
import unittest

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "scripts", "imports"))
import import_gbif as G          # noqa: E402
import import_open_meteo as OM   # noqa: E402
import import_plant_images as PI  # noqa: E402
import pgutil                    # noqa: E402

DB = f"mg_imp_test_{os.getpid()}"


def migrations():
    files = glob.glob(os.path.join(ROOT, "backend", "src", "main", "resources", "db", "migration", "V*.sql"))
    return sorted(files, key=lambda p: int(re.search(r"V(\d+)__", os.path.basename(p)).group(1)))


def synthetic_daily(years=(2022, 2023)):
    """2 ans de données fictives : température constante par mois, 1 mm de pluie le 1er de chaque mois."""
    import datetime
    t, mean, mx, mn, rain, hum = [], [], [], [], [], []
    for y in years:
        d = datetime.date(y, 1, 1)
        while d.year == y:
            t.append(d.isoformat())
            base = 10 + d.month            # janvier 11 ... décembre 22
            mean.append(base); mx.append(base + 5); mn.append(base - 5)
            rain.append(1.0 if d.day == 1 else 0.0); hum.append(60.0)
            d += datetime.timedelta(days=1)
    return {"time": t, "temperature_2m_mean": mean, "temperature_2m_max": mx, "temperature_2m_min": mn,
            "precipitation_sum": rain, "relative_humidity_2m_mean": hum}


class ImportTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        subprocess.run(["psql", "-d", "postgres", "-X", "-q", "-c", f"CREATE DATABASE {DB}"], env=pgutil._env(), check=True)
        for f in migrations():
            pgutil.run_file(DB, f)

    @classmethod
    def tearDownClass(cls):
        subprocess.run(["psql", "-d", "postgres", "-X", "-q", "-c", f"DROP DATABASE IF EXISTS {DB}"], env=pgutil._env())

    # --- GBIF ---
    def test_gbif_classification(self):
        self.assertEqual(G.classify("Olea europaea", {"matchType": "EXACT", "status": "ACCEPTED", "usageKey": 2986048})[:2], ("GBIF_MATCHED", 2986048))
        st, key, note = G.classify("X", {"matchType": "EXACT", "status": "SYNONYM", "acceptedUsageKey": 5, "species": "Y z"})
        self.assertEqual((st, key), ("GBIF_MATCHED", 5)); self.assertIn("synonyme", note)
        self.assertEqual(G.classify("Rosa × hybrida", {"matchType": "NONE"})[:2], ("UNVERIFIED_SEED", None))
        self.assertIsNone(G.classify("X", {"matchType": "FUZZY", "usageKey": 9})[1])  # approchée : jamais appliquée

    def test_gbif_sql_applies(self):
        sql = G.build_sql({"Olea europaea": ("GBIF_MATCHED", 2986048, None), "Rosa × hybrida": ("UNVERIFIED_SEED", None, "x")})
        with tempfile.NamedTemporaryFile("w", suffix=".sql", delete=False, encoding="utf-8") as f:
            f.write(sql)
        pgutil.run_file(DB, f.name); os.unlink(f.name)
        r = pgutil.query(DB, "SELECT gbif_key, verification_status FROM plants WHERE scientific_name = 'Olea europaea'")[0]
        self.assertEqual(r, ["2986048", "GBIF_MATCHED"])
        self.assertEqual(pgutil.query(DB, "SELECT verification_status FROM plants WHERE scientific_name = 'Rosa × hybrida'")[0][0], "UNVERIFIED_SEED")
        self.assertTrue(pgutil.query(DB, "SELECT retrieved_at FROM data_sources WHERE code = 'GBIF'")[0][0])

    # --- Open-Meteo ---
    def test_aggregate_values(self):
        agg = OM.aggregate(synthetic_daily())
        self.assertEqual(agg["years"], 2)
        self.assertAlmostEqual(agg["monthly"][1]["mean"], 11.0)
        self.assertAlmostEqual(agg["monthly"][1]["min"], 6.0)
        self.assertAlmostEqual(agg["monthly"][12]["max"], 27.0)
        self.assertAlmostEqual(agg["monthly"][3]["rain"], 1.0)          # 1 mm par mois et par an
        a = agg["annual"]
        self.assertAlmostEqual(a["rain"], 12.0)
        self.assertAlmostEqual(a["min"], 6.0)                            # moyenne des minimums du mois le plus froid
        self.assertAlmostEqual(a["max"], 27.0)                           # moyenne des maximums du mois le plus chaud
        self.assertAlmostEqual(a["abs_min"], 6.0); self.assertAlmostEqual(a["hum"], 60.0)

    def test_aggregate_handles_missing_values(self):
        d = synthetic_daily((2023,)); d["relative_humidity_2m_mean"] = [None] * len(d["time"]); d["precipitation_sum"][5] = None
        agg = OM.aggregate(d)
        self.assertIsNone(agg["annual"]["hum"])
        self.assertIn("NULL", OM.build_sql("tetouan", agg, "2023-2023"))

    def test_open_meteo_sql_replaces_estimates(self):
        before = pgutil.query(DB, "SELECT is_estimated, rainfall_mm FROM climate_data cd JOIN cities c ON c.id = cd.city_id WHERE c.slug = 'tetouan' AND period_type = 'ANNUAL'")[0]
        self.assertEqual(before[0], "t")
        sql = OM.build_sql("tetouan", OM.aggregate(synthetic_daily()), "2022-2023", elevation=79.6)
        with tempfile.NamedTemporaryFile("w", suffix=".sql", delete=False, encoding="utf-8") as f:
            f.write(sql)
        pgutil.run_file(DB, f.name)
        pgutil.run_file(DB, f.name)  # idempotent : un second import ne duplique rien
        os.unlink(f.name)
        rows = pgutil.query(DB, "SELECT period_type, count(*), bool_and(NOT is_estimated) FROM climate_data cd JOIN cities c ON c.id = cd.city_id WHERE c.slug = 'tetouan' GROUP BY 1 ORDER BY 1")
        self.assertEqual(rows, [["ANNUAL", "1", "t"], ["MONTHLY", "12", "t"]])
        self.assertEqual(pgutil.query(DB, "SELECT rainfall_mm FROM climate_data cd JOIN cities c ON c.id = cd.city_id WHERE c.slug = 'tetouan' AND period_type = 'ANNUAL'")[0][0], "12.0")
        self.assertEqual(pgutil.query(DB, "SELECT altitude_m FROM cities WHERE slug = 'tetouan'")[0][0], "80")
        # le moteur lit désormais la valeur mesurée : plus marquée « estimée » pour Tétouan
        est = pgutil.query(DB, "SELECT is_estimated FROM v_city_climate WHERE slug = 'tetouan'")[0][0]
        self.assertEqual(est, "f")

    # --- Images PlantVillage ---
    def test_plant_images_pipeline(self):
        with tempfile.TemporaryDirectory() as root, tempfile.TemporaryDirectory() as out:
            for cls, n in (("Tomato___Early_blight", 30), ("Tomato___healthy", 20), ("Grape___Black_rot", 10)):
                os.makedirs(os.path.join(root, cls))
                for i in range(n):
                    open(os.path.join(root, cls, f"img{i}.JPG"), "wb").close()
            open(os.path.join(root, "Tomato___healthy", "notes.txt"), "w").close()  # ignoré
            rows = PI.scan(root)
            self.assertEqual(len(rows), 60)
            self.assertEqual(rows, PI.scan(root))                                   # split déterministe
            self.assertEqual({r[2] for r in rows}, {"TRAIN", "VAL", "TEST"})
            csv_path = os.path.join(out, "x.csv")
            import csv
            with open(csv_path, "w", encoding="utf-8", newline="") as fh:
                csv.writer(fh).writerows(rows)
            sql_path = os.path.join(out, "x.sql")
            with open(sql_path, "w", encoding="utf-8") as fh:
                fh.write(PI.build_sql("PLANTVILLAGE", csv_path))
            pgutil.run_file(DB, sql_path); pgutil.run_file(DB, sql_path)             # idempotent
        self.assertEqual(pgutil.query(DB, "SELECT count(*) FROM dataset_images")[0][0], "60")
        self.assertEqual(pgutil.query(DB, "SELECT count(*) FROM dataset_images d JOIN diseases x ON x.id = d.disease_id WHERE x.code = 'EARLY_BLIGHT'")[0][0], "30")
        self.assertEqual(pgutil.query(DB, "SELECT count(*) FROM dataset_images WHERE class_label = 'Tomato___healthy' AND disease_id IS NULL AND plant_id IS NOT NULL")[0][0], "20")
        # classe sans fiche vérifiée : jamais de lien inventé
        self.assertEqual(pgutil.query(DB, "SELECT count(*) FROM dataset_images WHERE class_label = 'Grape___Black_rot' AND plant_id IS NULL AND disease_id IS NULL")[0][0], "10")


if __name__ == "__main__":
    unittest.main(verbosity=2)
