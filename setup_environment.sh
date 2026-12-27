#!/usr/bin/env bash
# =============================================================================
# Phase 4 - environment setup (Linux / macOS). Run from the project root:
#     bash setup_environment.sh
# What it does, step by step:
#   1. Creates an isolated Python environment in .venv (does not touch system Python)
#   2. Installs PyTorch CPU-only (small download, no GPU needed)
#   3. Installs every other library at the exact versions in requirements.txt
#   4. Registers a Jupyter kernel called "FMCG Forecasting (.venv)"
#   5. Creates the project folders and runs the environment verification
# =============================================================================
set -e
PY=${PYTHON:-python3}

echo "Step 1/5: creating virtual environment .venv"
$PY -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip

echo "Step 2/5: installing PyTorch (CPU-only build)"
# CPU wheel index; if your network blocks it, the standard PyPI build also works on CPU:
#   pip install torch==2.15.0
pip install torch==2.15.0 --index-url https://download.pytorch.org/whl/cpu || pip install torch==2.15.0

echo "Step 3/5: installing pinned libraries"
pip install -r requirements.txt

echo "Step 4/5: registering Jupyter kernel"
python -m ipykernel install --sys-prefix --name fmcg --display-name "FMCG Forecasting (.venv)"

echo "Step 5/5: creating folders and verifying the environment"
python src/setup_project_structure.py
python -m pytest -q tests
python src/verify_environment.py
