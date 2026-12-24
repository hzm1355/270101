# Reproduction workspace

This directory contains the fixed-version inputs for the first benchmark in the paper.

## Current contents

- `software/` has the supplied MadGraph5_aMC@NLO 3.7.3, SMEFTsim 3.0.2, Pythia 8.317, Delphes 3.5.1, ROOT 6.32.04 and NNPDF3.0 archives after extraction.
- `cards/generate_uu3111.mg5` imports `SMEFTsim_general_MwScheme_UFO` and generates `uu -> tu` plus the charge-conjugate process.
- The benchmark coefficient is `cuuRe1113`, which is the SMEFTsim parameter corresponding to the Hermitian representative of `O_uu^(3111)`. Set it to 1 with `LambdaSMEFT = 1000 GeV` for the unit coefficient point.
- `cards/madspin_semileptonic.dat` keeps the `t -> b l+ vl` and conjugate semileptonic channels.
- `cards/pythia_uu3111.cmnd` fixes the A14 tune through `Tune:pp = 14` and seed 3111.

## Linux/WSL execution order

1. Copy `repro/` into the Linux filesystem. The supplied ROOT archive is an Ubuntu 22.04 GCC 11 build.
2. Source `cards/env.sh` after setting `REPRO_ROOT`.
3. Copy `SMEFTsim_general_MwScheme_UFO` into `$MG5_ROOT/models` if it is absent.
4. Launch `mg5_aMC cards/generate_uu3111.mg5`.
5. Run MadSpin on the generated LHE file with `cards/madspin_semileptonic.dat`.
6. Compile Pythia and Delphes in Linux, then shower the LHE file and run `delphes` with `software/delphes-3.5.1/cards/delphes_card_ATLAS.tcl`.
7. Record the exact compiler, ROOT, FastJet, LHAPDF and PDF versions in `logs/environment.txt` together with the run seed and cross section.

The Windows host currently cannot enumerate WSL distributions from this session, so the Linux build and event generation remain to be run inside WSL2 or another Linux host.

## Suggested WSL command

From Ubuntu, use `/mnt/d/desktop1/29509/repro` as `REPRO_ROOT` if the Windows drive is mounted there.

```bash
cd /mnt/d/desktop1/29509/repro
export REPRO_ROOT=$PWD
source cards/env.sh
bash scripts/setup_ubuntu.sh
bash scripts/run_uu3111_smoke.sh
```

LHAPDF and FastJet are external prerequisites. The supplied NNPDF archive is the PDF data only.
