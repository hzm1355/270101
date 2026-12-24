#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/../cards/env.sh"

PROCESS_DIR="$REPRO_ROOT/events/uu3111_LO"
MG5_SCRIPT="$REPRO_ROOT/cards/launch_uu3111_smoke.mg5"

cat > "$MG5_SCRIPT" <<EOF
launch $PROCESS_DIR
set nevents 1000
set iseed 3111
set ebeam1 6500
set ebeam2 6500
set pdlabel lhapdf
set lhaid 260000
set param_card $REPRO_ROOT/cards/param_card_uu3111_unit.dat
EOF

"$MG5_ROOT/bin/mg5_aMC" "$REPRO_ROOT/cards/generate_uu3111.mg5"
"$MG5_ROOT/bin/mg5_aMC" "$MG5_SCRIPT"

cp "$REPRO_ROOT/cards/param_card_uu3111_unit.dat" "$PROCESS_DIR/Cards/param_card.dat"
echo "Generated smoke sample in $PROCESS_DIR"
