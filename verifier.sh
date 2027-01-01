#!/usr/bin/env bash
# Usage : bash verifier.sh /chemin/vers/mathlib4
set -euo pipefail
proof="$(cd "$(dirname "$0")" && pwd)/Borne324.lean"
cd "${1:?Indiquer le répertoire de Mathlib 4.19.0}"
test "$(git rev-parse HEAD)" = c44e0c8ee63ca166450922a373c7409c5d26b00b || {
  echo "Révision de Mathlib inattendue" >&2
  exit 1
}
lean --version
printf "Mathlib %s\n" "$(git rev-parse HEAD)"
sha256sum "$proof" | cut -d ' ' -f1
if grep -En '(^|[^[:alnum:]_])(sorry|admit|axiom|unsafe|native_decide)([^[:alnum:]_]|$)' "$proof"; then
  echo "Construction non autorisée dans cette preuve" >&2
  exit 1
fi
lake env lean -j2 -DwarningAsError=true "$proof"
