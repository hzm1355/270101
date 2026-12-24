#!/usr/bin/env bash
set -euo pipefail

REPRO_ROOT="${REPRO_ROOT:-$HOME/tqqq-repro}"
MG5_ROOT="$REPRO_ROOT/software/MG5_aMC_v3_7_3"
PYTHIA8_ROOT="$REPRO_ROOT/software/pythia8317"
DELPHES_ROOT="$REPRO_ROOT/software/delphes-3.5.1"
ROOT_ROOT="$REPRO_ROOT/software/root"

command -v g++ >/dev/null || { echo 'g++ is required'; exit 2; }
command -v make >/dev/null || { echo 'make is required'; exit 2; }
command -v python3 >/dev/null || { echo 'python3 is required'; exit 2; }

if [[ ! -x "$PYTHIA8_ROOT/configure" ]]; then
  echo "Missing Pythia source at $PYTHIA8_ROOT"; exit 2
fi
if [[ ! -f "$DELPHES_ROOT/Makefile" ]]; then
  echo "Missing Delphes source at $DELPHES_ROOT"; exit 2
fi

cd "$PYTHIA8_ROOT"
./configure --prefix="$PYTHIA8_ROOT" --with-root="$ROOT_ROOT"
make -j"${JOBS:-2}"
make install

cd "$DELPHES_ROOT"
make -j"${JOBS:-2}"

cat > "$REPRO_ROOT/logs/environment.txt" <<EOF
UTC=$(date -u +%Y-%m-%dT%H:%M:%SZ)
compiler=$(g++ --version | head -n 1)
python=$(python3 --version)
root=$($ROOT_ROOT/bin/root-config --version 2>/dev/null || echo unavailable)
fastjet=$($ROOT_ROOT/bin/fastjet-config --version 2>/dev/null || echo unavailable)
lhapdf=$(lhapdf --version 2>/dev/null | head -n 1 || echo unavailable)
madgraph=3.7.3
smeftsim=3.0.2
pythia=8.317
delphes=3.5.1
pdf=NNPDF30_nlo_as_0118
tune=A14
EOF

echo "Build complete. Environment recorded in $REPRO_ROOT/logs/environment.txt"
