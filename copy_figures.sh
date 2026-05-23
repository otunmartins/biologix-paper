#!/usr/bin/env bash
# Copy/generate figures for this preprint from a local insulin-ai checkout.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
FIG="$HERE/figures"
INSULIN_AI_ROOT="${INSULIN_AI_ROOT:-$(cd "$HERE/../insulin-ai" 2>/dev/null && pwd || true)}"
PY=""
if [[ -x "$HOME/miniforge3/envs/biologix-ai-sim/bin/python" ]]; then
  PY="$HOME/miniforge3/envs/biologix-ai-sim/bin/python"
fi
if [[ -z "$INSULIN_AI_ROOT" || ! -d "$INSULIN_AI_ROOT/runs" ]]; then
  echo "Set INSULIN_AI_ROOT to your insulin-ai clone (with runs/)." >&2
  exit 1
fi
mkdir -p "$FIG"
cp "$INSULIN_AI_ROOT/runs/insulin-stabilize-iter1/structures/polycarbonate_alt_lactide.png" \
   "$FIG/insulin_pc_alt_lactide.png"
if [[ -n "$PY" ]]; then
  "$PY" -c "
from rdkit import Chem
from rdkit.Chem import Draw
mol = Chem.MolFromSmiles('O=C(NC(=O)CC)CC')
Draw.MolToFile(mol, '${FIG}/adalimumab_amide_ketone.png', size=(420, 320))
"
  "$PY" "$INSULIN_AI_ROOT/scripts/generate_biologics_showcase_chemviz.py"
fi
echo "Figures ready in $FIG"
