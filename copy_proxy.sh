#!/bin/bash

# Step 1: Crea nuova proxy
voms-proxy-init -voms cms -valid 192:00
PROXY_SRC=$(voms-proxy-info -path)

# Step 2: Destinazione persistente
PROXY_DST="/afs/cern.ch/user/e/ecasilar/.x509up_u142167"

# Step 3: Copia con permessi corretti
cp "$PROXY_SRC" "$PROXY_DST"
chmod 600 "$PROXY_DST"

echo "Proxy copied to: $PROXY_DST"
