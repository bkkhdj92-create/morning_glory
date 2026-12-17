# -*- coding: utf-8 -*-
"""Petit utilitaire : exécute du SQL via le client psql (aucune dépendance Python à installer)."""
import os
import subprocess


def _env():
    env = dict(os.environ)
    env.setdefault("PGHOST", "localhost")
    env.setdefault("PGPORT", "5432")
    env.setdefault("PGUSER", "postgres")
    env.setdefault("PGPASSWORD", "postgres")
    return env


def query(db, sql):
    """Retourne les lignes (listes de str, séparées par '|') d'une requête SELECT."""
    out = subprocess.run(["psql", "-d", db, "-X", "-A", "-t", "-F", "\t", "-v", "ON_ERROR_STOP=1", "-c", sql],
                         env=_env(), capture_output=True, text=True, check=True).stdout
    return [line.split("\t") for line in out.splitlines() if line.strip()]


def run_file(db, path):
    subprocess.run(["psql", "-d", db, "-X", "-q", "-v", "ON_ERROR_STOP=1", "-f", path], env=_env(), check=True)


def q(v):
    return "NULL" if v is None else "'" + str(v).replace("'", "''") + "'"
