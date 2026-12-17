#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Importe la climatologie mesurée/réanalysée (Open-Meteo, ERA5) de chaque ville dans climate_data.

  python3 scripts/imports/import_open_meteo.py --db morning_glory --start 2015 --end 2024 [--apply]

Pour chaque ville : 12 lignes MONTHLY + 1 ligne ANNUAL (is_estimated = FALSE, source OPEN_METEO).
ANNUAL.temp_min_c = moyenne des minimums du mois le plus froid ; ANNUAL.temp_max_c = moyenne des maximums du mois le plus chaud
(mêmes définitions que les valeurs estimées, pour que le moteur de recommandation reste cohérent).
Licence : Open-Meteo, données CC BY 4.0 (attribution) ; l'API gratuite est réservée à un usage non commercial.
Précision : grille ERA5 d'environ 9 à 25 km ; en zone côtière ou montagneuse la valeur peut différer de la station locale.
"""
import argparse
import collections
import datetime
import json
import os
import sys
import time
import urllib.parse
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pgutil  # noqa: E402

API = "https://archive-api.open-meteo.com/v1/archive?"
DAILY = "temperature_2m_mean,temperature_2m_max,temperature_2m_min,precipitation_sum,relative_humidity_2m_mean"


def fetch(lat, lon, start, end):
    url = API + urllib.parse.urlencode({"latitude": lat, "longitude": lon, "start_date": f"{start}-01-01", "end_date": f"{end}-12-31",
                                        "daily": DAILY, "timezone": "Africa/Casablanca"})
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "MorningGlory-import/1.0"}), timeout=60) as r:
        return json.load(r)


def _mean(xs):
    xs = [x for x in xs if x is not None]
    return sum(xs) / len(xs) if xs else None


def aggregate(daily):
    """daily : dict de listes (time, temperature_2m_mean/max/min, precipitation_sum, relative_humidity_2m_mean).
    Retourne {'monthly': {1..12: {...}}, 'annual': {...}, 'years': n}."""
    times = daily["time"]
    by_month = collections.defaultdict(lambda: collections.defaultdict(list))
    rain_year_month = collections.defaultdict(float)
    years = set()
    for i, t in enumerate(times):
        y, m = int(t[:4]), int(t[5:7])
        years.add(y)
        for k in ("temperature_2m_mean", "temperature_2m_max", "temperature_2m_min", "relative_humidity_2m_mean"):
            vals = daily.get(k)
            by_month[m][k].append(vals[i] if vals else None)
        p = (daily.get("precipitation_sum") or [None] * len(times))[i]
        if p is not None:
            rain_year_month[(y, m)] += p
    n_years = max(len(years), 1)
    monthly = {}
    for m in range(1, 13):
        d = by_month[m]
        if not d:
            continue
        monthly[m] = {
            "mean": _mean(d["temperature_2m_mean"]), "min": _mean(d["temperature_2m_min"]), "max": _mean(d["temperature_2m_max"]),
            "abs_min": min((x for x in d["temperature_2m_min"] if x is not None), default=None),
            "abs_max": max((x for x in d["temperature_2m_max"] if x is not None), default=None),
            "rain": sum(v for (yy, mm), v in rain_year_month.items() if mm == m) / n_years,
            "hum": _mean(d["relative_humidity_2m_mean"]),
        }
    if not monthly:
        raise ValueError("aucune donnée")
    annual = {
        "mean": _mean([v["mean"] for v in monthly.values()]),
        "min": min(v["min"] for v in monthly.values() if v["min"] is not None),
        "max": max(v["max"] for v in monthly.values() if v["max"] is not None),
        "abs_min": min(v["abs_min"] for v in monthly.values() if v["abs_min"] is not None),
        "abs_max": max(v["abs_max"] for v in monthly.values() if v["abs_max"] is not None),
        "rain": sum(v["rain"] for v in monthly.values()),
        "hum": _mean([v["hum"] for v in monthly.values()]),
    }
    return {"monthly": monthly, "annual": annual, "years": n_years}


def _n(v, d=2):
    return "NULL" if v is None else str(round(v, d))


def build_sql(slug, agg, period, elevation=None):
    ref = pgutil.q(period)
    city = f"(SELECT id FROM cities WHERE slug = {pgutil.q(slug)})"
    src = "(SELECT id FROM data_sources WHERE code = 'OPEN_METEO')"
    rows = []
    for m, v in sorted(agg["monthly"].items()):
        rows.append(f"({city}, 'MONTHLY', {m}, {_n(v['mean'])}, {_n(v['min'])}, {_n(v['max'])}, {_n(v['abs_min'])}, {_n(v['abs_max'])}, {_n(v['rain'], 1)}, {_n(v['hum'])}, {ref}, FALSE, {src})")
    a = agg["annual"]
    rows.append(f"({city}, 'ANNUAL', NULL, {_n(a['mean'])}, {_n(a['min'])}, {_n(a['max'])}, {_n(a['abs_min'])}, {_n(a['abs_max'])}, {_n(a['rain'], 1)}, {_n(a['hum'])}, {ref}, FALSE, {src})")
    sql = ("INSERT INTO climate_data (city_id, period_type, month, temp_mean_c, temp_min_c, temp_max_c, abs_min_c, abs_max_c, rainfall_mm, humidity_pct, reference_period, is_estimated, source_id) VALUES\n"
           + ",\n".join(rows) +
           "\nON CONFLICT (city_id, period_type, (COALESCE(month, 0))) DO UPDATE SET temp_mean_c = EXCLUDED.temp_mean_c, temp_min_c = EXCLUDED.temp_min_c, "
           "temp_max_c = EXCLUDED.temp_max_c, abs_min_c = EXCLUDED.abs_min_c, abs_max_c = EXCLUDED.abs_max_c, rainfall_mm = EXCLUDED.rainfall_mm, "
           "humidity_pct = EXCLUDED.humidity_pct, reference_period = EXCLUDED.reference_period, is_estimated = FALSE, source_id = EXCLUDED.source_id, notes = NULL;\n")
    if elevation is not None:
        sql += f"UPDATE cities SET altitude_m = {int(round(elevation))} WHERE slug = {pgutil.q(slug)} AND altitude_m IS NULL;\n"
    return sql


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--db", default="morning_glory")
    ap.add_argument("--start", type=int, default=2015)
    ap.add_argument("--end", type=int, default=2024)
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--out", default=os.path.join(os.path.dirname(__file__), "..", "out"))
    a = ap.parse_args()
    period = f"{a.start}-{a.end}"
    cities = pgutil.query(a.db, "SELECT slug, latitude, longitude FROM cities ORDER BY id")
    parts, failed = ["BEGIN;"], []
    for slug, lat, lon in cities:
        try:
            data = fetch(lat, lon, a.start, a.end)
            parts.append(build_sql(slug, aggregate(data["daily"]), period, data.get("elevation")))
            print(f"  {slug}: ok")
        except Exception as e:
            failed.append(slug)
            print(f"  {slug}: ÉCHEC ({e})")
        time.sleep(1.0)  # respecter la limite de requêtes de l'API gratuite
    parts.append(f"UPDATE data_sources SET retrieved_at = '{datetime.date.today().isoformat()}' WHERE code = 'OPEN_METEO';")
    parts.append("COMMIT;")
    os.makedirs(a.out, exist_ok=True)
    path = os.path.join(a.out, "open_meteo_climate.sql")
    open(path, "w", encoding="utf-8").write("\n".join(parts) + "\n")
    print(f"{len(cities) - len(failed)}/{len(cities)} villes importées. SQL : {path}")
    if failed:
        print("À relancer pour :", ", ".join(failed))
    if a.apply:
        pgutil.run_file(a.db, path)
        print("Appliqué.")


if __name__ == "__main__":
    main()
