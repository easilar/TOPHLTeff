#!/bin/bash
# Full 2024 (C-I) reprocessing for the Run 3 paper.
# Usage:
#   bash run2024.sh lists    # make input/<tag>.txt from DAS (PromptReco)
#   bash run2024.sh submit   # submit the condor skim jobs
# Output: /eos/user/e/ecasilar/forTopHLT/<era>/v5For{Hadronic,Electron,Muon}2024/
set -e
cd "$(dirname "$0")"
ERAS="C D E F G H I"

case "$1" in
  lists)
    for e in $ERAS; do
      python3 generateInputList.py --tag Muon2024$e
      python3 generateInputList.py --tag EGamma2024$e
    done
    wc -l input/Muon2024?.txt input/EGamma2024?.txt
    ;;
  submit)
    for e in $ERAS; do
      # hadronic and electron+jets triggers: measured on Muon data (IsoMu24 reference)
      python3 subJobs.py --tag Muon2024$e   --jobVersion v5ForHadronic2024 --ifHadronic --user ecasilar
      python3 subJobs.py --tag Muon2024$e   --jobVersion v5ForElectron2024 --user ecasilar
      # muon+jets triggers: measured on EGamma data
      python3 subJobs.py --tag EGamma2024$e --jobVersion v5ForMuon2024     --user ecasilar
    done
    ;;
  *) echo "usage: $0 lists|submit"; exit 1 ;;
esac
