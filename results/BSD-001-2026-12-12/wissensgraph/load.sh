#!/usr/bin/env bash
# Build the BSD-001 theorem graph in RustedDuck (in-memory) and run queries.sql (+ optional extra .sql).
# Source of truth: graph/core-*.csv (wins on duplicate ids) then recovery/T00*-*.csv. Duplicate edges dropped.
set -euo pipefail
cd "$(dirname "$0")"
python3 - <<'P' > /tmp/claude-0/bsd001-graph.sql
import csv, glob
q = lambda r: ",".join("'" + x.replace("'", "''") + "'" for x in r)
print("CREATE TABLE nodes (id VARCHAR, label VARCHAR, source VARCHAR, status VARCHAR);")
print("CREATE TABLE edges (src VARCHAR, dst VARCHAR, kind VARCHAR);")
seen, es = set(), set()
for f in ["core-nodes.csv"] + sorted(glob.glob("../recovery/*-nodes.csv")):
    for r in list(csv.reader(open(f)))[1:]:
        if len(r) == 4 and r[0] not in seen:
            seen.add(r[0]); print(f"INSERT INTO nodes VALUES ({q(r)});")
for f in ["core-edges.csv"] + sorted(glob.glob("../recovery/*-edges.csv")):
    for r in list(csv.reader(open(f)))[1:]:
        if len(r) == 3 and tuple(r) not in es:
            es.add(tuple(r)); print(f"INSERT INTO edges VALUES ({q(r)});")
P
cat /tmp/claude-0/bsd001-graph.sql queries.sql ${1:-} | /root/RustedDuck/target/release/rustedduck | grep -v '^OK'
