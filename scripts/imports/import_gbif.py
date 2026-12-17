#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Confirme les noms scientifiques des plantes via l'API GBIF (species/match) et enregistre la clé GBIF.

  python3 scripts/imports/import_gbif.py --db morning_glory            # génère scripts/out/gbif_update.sql
  python3 scripts/imports/import_gbif.py --db morning_glory --apply    # et l'applique

Règles : on ne renomme jamais une plante automatiquement. Un nom accepté (EXACT + ACCEPTED) passe en GBIF_MATCHED ;
un synonyme reçoit la clé du nom accepté et est listé dans le rapport pour relecture ; sinon la plante reste UNVERIFIED_SEED.
Licence : les données taxonomiques GBIF sont en CC0 ; vérifier la licence de chaque média avant de l'utiliser.
"""
import argparse
import datetime
import json
import os
import sys
import time
import urllib.parse
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pgutil  # noqa: E402

API = "https://api.gbif.org/v1/species/match?"


def fetch(name):
    url = API + urllib.parse.urlencode({"name": name, "kingdom": "Plantae", "strict": "false"})
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "MorningGlory-import/1.0"}), timeout=30) as r:
        return json.load(r)


def classify(name, m):
    """Transforme la réponse GBIF en décision : (statut, clé GBIF ou None, note)."""
    mt, status = m.get("matchType"), m.get("status")
    if mt == "EXACT" and status == "ACCEPTED" and m.get("usageKey"):
        return "GBIF_MATCHED", m["usageKey"], None
    if mt in ("EXACT", "FUZZY") and status == "SYNONYM" and m.get("acceptedUsageKey"):
        return "GBIF_MATCHED", m["acceptedUsageKey"], f"synonyme de « {m.get('species') or m.get('scientificName')} » : relire le nom"
    if mt == "FUZZY" and m.get("usageKey"):
        return "UNVERIFIED_SEED", None, f"correspondance approchée « {m.get('scientificName')} » (non appliquée)"
    return "UNVERIFIED_SEED", None, "aucune correspondance GBIF"


def build_sql(decisions):
    today = datetime.date.today().isoformat()
    lines = ["-- Généré par import_gbif.py", "BEGIN;"]
    for name, (status, key, _note) in decisions.items():
        if key is not None:
            lines.append(f"UPDATE plants SET gbif_key = {int(key)}, verification_status = {pgutil.q(status)} WHERE scientific_name = {pgutil.q(name)};")
    lines.append(f"UPDATE data_sources SET retrieved_at = {pgutil.q(today)} WHERE code = 'GBIF';")
    lines.append("COMMIT;")
    return "\n".join(lines) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default="morning_glory")
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--out", default=os.path.join(os.path.dirname(__file__), "..", "out"))
    a = ap.parse_args()
    names = [r[0] for r in pgutil.query(a.db, "SELECT scientific_name FROM plants ORDER BY id")]
    decisions, report = {}, []
    for n in names:
        try:
            decisions[n] = classify(n, fetch(n))
        except Exception as e:  # réseau, quota...
            decisions[n] = ("UNVERIFIED_SEED", None, f"erreur réseau : {e}")
        if decisions[n][2]:
            report.append(f"{n}: {decisions[n][2]}")
        time.sleep(0.2)
    os.makedirs(a.out, exist_ok=True)
    path = os.path.join(a.out, "gbif_update.sql")
    open(path, "w", encoding="utf-8").write(build_sql(decisions))
    ok = sum(1 for d in decisions.values() if d[1] is not None)
    print(f"{ok}/{len(names)} plantes confirmées. SQL : {path}")
    for line in report:
        print("  à revoir -", line)
    if a.apply:
        pgutil.run_file(a.db, path)
        print("Appliqué.")


if __name__ == "__main__":
    main()
