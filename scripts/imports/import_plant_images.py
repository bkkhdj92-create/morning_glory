#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Indexe les images PlantVillage / PlantDoc dans dataset_images et les relie aux fiches vérifiées.

  1) Télécharger le jeu (voir docs/DATASETS.md), par exemple :
       git clone --depth 1 https://github.com/spMohanty/PlantVillage-Dataset data/PlantVillage-Dataset
     La structure attendue est  <racine>/<Classe>/<image>.jpg  (ex. Tomato___Early_blight/xxx.JPG).
  2) python3 scripts/imports/import_plant_images.py --db morning_glory --dataset PLANTVILLAGE --root data/PlantVillage-Dataset/raw/color [--apply]

Seules les MÉTADONNÉES vont dans PostgreSQL (chemin relatif, classe, split train/val/test déterministe 80/10/10) ; les fichiers restent sur disque.
Le lien plante/maladie vient d'ai_class_mappings : une classe sans correspondance vérifiée garde plant_id/disease_id NULL
(aucune information de traitement n'est supposée présente dans le jeu d'images).
Licences : PlantVillage (voir dépôt, CC0 indiqué) et PlantDoc (CC BY 4.0 indiqué) — vérifier et citer la source.
"""
import argparse
import csv
import hashlib
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pgutil  # noqa: E402

EXT = {".jpg", ".jpeg", ".png"}
SOURCE = {"PLANTVILLAGE": "PLANTVILLAGE", "PLANTDOC": "PLANTDOC", "OTHER": None}


def split_for(rel_path):
    """Répartition déterministe (indépendante de l'ordre de parcours) : 80 % TRAIN, 10 % VAL, 10 % TEST."""
    h = int(hashlib.sha1(rel_path.encode("utf-8")).hexdigest(), 16) % 100
    return "TRAIN" if h < 80 else ("VAL" if h < 90 else "TEST")


def scan(root):
    rows = []
    for cls in sorted(os.listdir(root)):
        d = os.path.join(root, cls)
        if not os.path.isdir(d):
            continue
        for fn in sorted(os.listdir(d)):
            if os.path.splitext(fn)[1].lower() in EXT:
                rel = f"{cls}/{fn}"
                rows.append((cls, rel, split_for(rel)))
    return rows


def build_sql(dataset, csv_path):
    src = SOURCE[dataset]
    return f"""BEGIN;
CREATE TEMP TABLE stage_images (class_label text, relative_path text, split text) ON COMMIT DROP;
\\copy stage_images FROM '{csv_path}' WITH (FORMAT csv)
INSERT INTO dataset_images (dataset, class_label, relative_path, split, plant_id, disease_id, source_id)
SELECT '{dataset}', s.class_label, s.relative_path, s.split, m.plant_id, m.disease_id,
       {('(SELECT id FROM data_sources WHERE code = ' + pgutil.q(src) + ')') if src else 'NULL'}
FROM stage_images s
LEFT JOIN ai_class_mappings m ON m.class_label = s.class_label
ON CONFLICT (dataset, relative_path) DO NOTHING;
COMMIT;
"""


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default="morning_glory")
    ap.add_argument("--dataset", choices=list(SOURCE), required=True)
    ap.add_argument("--root", required=True)
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--out", default=os.path.join(os.path.dirname(__file__), "..", "out"))
    a = ap.parse_args()
    rows = scan(a.root)
    if not rows:
        sys.exit(f"Aucune image trouvée sous {a.root}")
    os.makedirs(a.out, exist_ok=True)
    csv_path = os.path.abspath(os.path.join(a.out, f"{a.dataset.lower()}_images.csv"))
    with open(csv_path, "w", encoding="utf-8", newline="") as f:
        csv.writer(f).writerows(rows)
    sql_path = os.path.join(a.out, f"{a.dataset.lower()}_images.sql")
    open(sql_path, "w", encoding="utf-8").write(build_sql(a.dataset, csv_path))
    classes = sorted({r[0] for r in rows})
    print(f"{len(rows)} images, {len(classes)} classes. SQL : {sql_path}")
    if a.apply:
        pgutil.run_file(a.db, sql_path)
        unmapped = pgutil.query(a.db, f"SELECT class_label, count(*) FROM dataset_images WHERE dataset = '{a.dataset}' AND disease_id IS NULL AND plant_id IS NULL GROUP BY 1 ORDER BY 1")
        print(f"Classes sans fiche vérifiée ({len(unmapped)}) : liens à compléter dans ai_class_mappings.")


if __name__ == "__main__":
    main()
