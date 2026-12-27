@echo off
REM ============================================================================
REM Phase 4 - environment setup (Windows). Run from the project root:
REM     setup_environment.bat
REM Steps: 1 venv, 2 PyTorch CPU, 3 pinned libraries, 4 Jupyter kernel, 5 verify
REM Requires Python 3.13 (python.org installer, "Add python.exe to PATH" ticked).
REM ============================================================================
echo Step 1/5: creating virtual environment .venv
python -m venv .venv || goto :error
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip

echo Step 2/5: installing PyTorch (CPU-only build)
pip install torch==2.15.0 --index-url https://download.pytorch.org/whl/cpu || pip install torch==2.15.0 || goto :error

echo Step 3/5: installing pinned libraries
pip install -r requirements.txt || goto :error

echo Step 4/5: registering Jupyter kernel
python -m ipykernel install --sys-prefix --name fmcg --display-name "FMCG Forecasting (.venv)"

echo Step 5/5: creating folders and verifying the environment
python src\setup_project_structure.py
python -m pytest -q tests
python src\verify_environment.py
goto :eof

:error
echo Setup failed at the step shown above. See README_ENVIRONMENT.md, section Troubleshooting.
exit /b 1
