#!/usr/bin/env bash
# Download demo checkpoints from Hugging Face into the current working directory.
# Requires: wget, unzip. Repo must remain public (or pass HF auth) for this URL to work.
set -euo pipefail

URL="https://huggingface.co/Gausson/LightGNN-Demo-Ckpts/resolve/main/example_checkpoints.zip?download=true"
ZIP="example_checkpoints.zip"

echo "[1/3] Downloading ${ZIP} ..."
wget -c "${URL}" -O "${ZIP}"

echo "[2/3] Unzipping into $(pwd) ..."
unzip -o "${ZIP}"

echo "[3/3] Removing archive ..."
rm -f "${ZIP}"

echo "Done."
