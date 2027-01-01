#!/usr/bin/env bash
# Run in the extracted directory. Argument: a local checkout of mathlib4 v4.19.0.
set -euo pipefail
lib="$(cd "${1:?mathlib4 directory required}" && pwd)"
cd "$(dirname "$0")"
sha256sum --quiet -c SHA256SUMS
bash verifier.sh "$lib" | tail -n +2 | diff -u <(tail -n +2 verification.txt) -
{ cat Borne324.lean; echo; cat Exemple.lean; } | (cd "$lib" && lake env lean -j2 -DwarningAsError=true --stdin) | diff -u controle-exemple.txt -
printf '%s\n' 'OK  Florn324.time_bound  Florn324.no_counterexample  Florn324.double_X'
