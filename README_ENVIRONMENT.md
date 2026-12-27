# Environment setup (Phase 4)

This sets up everything the project needs on a normal laptop. **No GPU is needed.** The project was verified on 2 CPU cores, 7.8 GB RAM and Python 3.13.

## What you need first
- **Python 3.13** from python.org. On Windows, tick "Add python.exe to PATH" during installation.
- About **6 GB of free disk space**. PyTorch is the largest library, and the CPU-only build is much smaller than the default build.
- The project folder, with the 14 original CSV files in `data/raw/`.

## Option A — one command

| System | Command (run inside the project folder) |
|---|---|
| Windows | `setup_environment.bat` |
| Linux / macOS | `bash setup_environment.sh` |

The script runs five steps and stops with a message if one fails. The last step prints `54 passed, 0 failed` when everything is ready.

## Option B — step by step

Each step explains what it does. On Windows, replace `source .venv/bin/activate` with `.venv\Scripts\activate`.

**Step 1 — Create an isolated environment.** A "virtual environment" is a private copy of Python just for this project, so the library versions here cannot clash with anything else on your computer.
```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
python -m pip install --upgrade pip
```

**Step 2 — Install PyTorch (CPU-only).** PyTorch runs the deep-learning models (LSTM, PatchTST, DCSInformer, TFT). The CPU build avoids downloading GPU drivers you don't need.
```bash
pip install torch==2.15.0 --index-url https://download.pytorch.org/whl/cpu
```

**Step 3 — Install the other libraries at fixed versions.** `requirements.txt` pins every version, so results can be reproduced exactly. `requirements-lock.txt` lists every sub-dependency too.
```bash
pip install -r requirements.txt
```

**Step 4 — Register the notebook kernel.** This lets Jupyter run the project notebook with this environment.
```bash
python -m ipykernel install --sys-prefix --name fmcg --display-name "FMCG Forecasting (.venv)"
```

**Step 5 — Create the folders and verify.**
```bash
python src/setup_project_structure.py   # creates any missing folder; never overwrites anything
python -m pytest -q tests                # unit tests (PatchTST padding)
python src/verify_environment.py         # 54 checks; writes outputs/environment/environment_report.md
```

## What the verification checks
1. Python version, CPU cores, RAM, free disk; that the project runs on CPU.
2. Every library imports, at the pinned version.
3. The exact functions the frozen methodology needs:
   - STL, MSTL, ETS(A,A,M) / ETS(A,N,A);
   - the Jeffreys bound;
   - the LightGBM Tweedie objective;
   - neuralforecast LSTM / PatchTST / TFT with covariates and quantile loss;
   - SHAP;
   - notebook and PDF tools;
   - the PatchTST 13-patch padding.
4. The 14 raw CSV files are unchanged (SHA-256) and read-only.
5. The frozen methodology file is unchanged.
6. `configs/config.yaml` matches the frozen split (weeks 1–125 train, 126–156 test), dates, origins, folds and ramp-up.
7. All 36 project folders exist.

No model is trained during verification. Functions are inspected, not fitted.

## Troubleshooting

| Problem | Fix |
|---|---|
| `python` not found | Reinstall Python with "Add to PATH" ticked, or use `py -3.13` on Windows |
| The PyTorch CPU index is blocked on your network | `pip install torch==2.15.0` (standard build; also runs on CPU, larger download) |
| A version is not available for your Python | Use Python 3.13; the pins were verified on 3.13 |
| "Raw files unchanged" fails | A file in `data/raw/` was edited or replaced. Restore the original CSVs; the checksums are in `data/raw_checksums.sha256` |
| "Raw files are read-only" fails on Windows | Right-click each CSV → Properties → tick Read-only. Linux/macOS: `chmod 444 data/raw/*.csv` |

## Phases 9–18: running the models, dashboard and report

All commands run inside the project folder with the virtual environment active. Every script verifies the approved
checksums first and stops if anything was changed.

| Mode | What it runs | Measured on 2 CPU cores, 7.8 GB RAM |
|---|---|---|
| **fast** | seed 42 of every model: `bash scripts/queue1_seed42.sh` then `bash scripts/queue2_seed42.sh` | see `outputs/metrics/run_modes.csv` |
| **full** (thesis) | fast + `scripts/queue3_seeds.sh` … `scripts/queue7_stl_tft.sh` (3 seeds, ablations, S1–S3) | see `outputs/metrics/run_modes.csv` |

Training is resumable: each deep model checkpoints every epoch in `models/<run>/ckpt.pt` (not included in the ZIP),
so an interrupted command can simply be started again.

**Evaluation, dashboard, report, notebooks, package**
```bash
python -m src.run_phase15_evaluation      # metrics, inference, ablations, S1-S3, figures, SHAP
streamlit run dashboard/app.py            # opens http://localhost:8501
python -m src.make_report_pdf             # deliverables/FMCG_Sales_Forecasting_Thesis_and_Viva_Guide.pdf
python -m src.make_final_notebook         # executes the Phase 9-15 and the complete notebook
python -m src.package_project             # final validation, checksums, ZIP + ZIP verification
python -m pytest -q tests                 # unit tests (incl. the dashboard smoke test)
```
