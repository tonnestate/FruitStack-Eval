#!/usr/bin/env bash
# Builds every .lean file in this tree standalone against a prebuilt Mathlib (v4.35.0, rev 56a0058).
# Usage: LEAN=/path/to/lean MATHLIB_LIB="<colon-separated .lake/packages/*/.lake/build/lib/lean dirs>" ./build_all.sh [jobs]
set -u; cd "$(dirname "$0")"; J=${1:-3}; OUT=$PWD/_out; LOG=$PWD/_logs; mkdir -p "$OUT" "$LOG"
export LEAN_PATH="$MATHLIB_LIB:$OUT"
# local modules imported by other files: compile to .olean first (retry until no progress)
DEPS=$(grep -h '^import ' $(find . -name '*.lean' -not -path './_*' -not -path './not_building/*') | awk '{print $2}' | grep -v -E '^(Mathlib|Std|Lean|Batteries|Aesop|Qq)' | sort -u)
todo="$DEPS"; for round in 1 2 3 4 5; do left=""; for m in $todo; do f=$(find . -name "$m.lean" -not -path './_*' -not -path './not_building/*' | head -1); [ -z "$f" ] && { echo "MISSING_DEP $m"; continue; }
  "$LEAN" -o "$OUT/$m.olean" "$f" > "$LOG/dep_$m.log" 2>&1 || left="$left $m"; done; todo="$left"; [ -z "$todo" ] && break; done
[ -n "$todo" ] && echo "UNBUILT_DEPS:$todo"
find . -name '*.lean' -not -path './_*' -not -path './not_building/*' | sort | xargs -P "$J" -I{} sh -c 'l="$0/$(echo {} | sed "s|^\./||; s|/|__|g").log"; if timeout 1800 "$1" {} > "$l" 2>&1; then echo "OK {}"; else echo "FAIL {}"; fi' "$LOG" "$LEAN" > "$PWD/_results.txt"
echo "OK=$(grep -c '^OK' _results.txt) FAIL=$(grep -c '^FAIL' _results.txt) SORRY_WARN=$(grep -l "declaration uses 'sorry'" $LOG/*.log 2>/dev/null | wc -l)"
