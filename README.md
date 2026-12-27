# FMCG Sales Forecasting — Phases 1–23, Ready-To-Run Package

M.Tech AI & Data Science project by Manthan Kewlani. The project forecasts weekly sales of **1,400 store × category series** (140 stores × 10 categories) of the provided FMCG transactional dataset (origin unverified), 1–12 weeks ahead.

**Beginners:** open `START_HERE.html` (double-click it). It explains everything in plain steps.

| Document | Purpose |
|---|---|
| `START_HERE.html` | Step-by-step Windows guide |
| `DELIVERY_README.md` | What is in the package, what was left out, and how it was tested |
| `DASHBOARD_README.md` | The 7-page dashboard |
| `PRESENTER_GUIDE.md` | Five key sentences, demo flow, likely viva questions |
| `presentation/` | Final slide deck (.pptx with speaker notes, and PDF) |
| `reports/FINAL_PROJECT_REPORT.md` | Results, decision, limitations and open checks |
| `FINAL_SUBMISSION/` | Thesis, PDFs, Excel files, final notebook |

## Quick start (Windows 10/11, 64-bit)
1. Extract the ZIP to a short folder, for example `C:\FMCG`.
2. Double-click `windows\1_setup.bat` once (1–5 minutes).
3. Double-click `windows\2_run_dashboard.bat`. The dashboard opens at http://localhost:8501.

| Launcher | What it does |
|---|---|
| `windows\1_setup.bat` | Checks the bundled Python 3.13 and all 166 pinned libraries, PyTorch (CPU) and LightGBM, the project files, the approved and raw-data checksums, and recomputes the C4a validation WAPE from saved forecasts. Writes `setup_report.txt`. |
| `windows\2_run_dashboard.bat` | Starts the local 7-page Streamlit dashboard. |
| `windows\3_run_forecast.bat` | Loads the saved LightGBM-median and PatchTST models (no retraining), rebuilds the C4a test-period forecasts with the frozen parameters and checks that they match the saved ones. Writes `results\forecast_run\`. |
| `windows\4_verify.bat` | Full verification: libraries, all saved models, forecasts, notebooks, the package manifest, the dashboard pages and the 36 unit tests. Writes `verify_report.txt`. |
| `windows\5_open_notebook.bat` | Opens the final master notebook in Jupyter. |

**Internet.** No internet connection is needed: Python and every library are pre-installed in `python\`. Internet is needed only if that folder is missing or damaged; setup then installs the pinned versions from PyPI (see `DELIVERY_README.md`).

**Hardware.** The package runs on the CPU only, with 2 threads, and needs 8 GB RAM and no GPU.

## Final results
All decisions use **validation** data (folds over weeks 90–125; fold 3 = targets 114–125, 108,371 rows, the same rows for every model).

| Model | Role | Result |
|---|---|---|
| **C4a** | **Selected** for the store × category weekly WAPE objective (Phase 22, retained in Phase 23) | Fold 3: WAPE 0.4028, MAE 2.918, RMSE 3.786, MASE 0.779, bias −0.042. Pooled folds 2–3: WAPE 0.3985 |
| **ENS21** | **Recommended** for aggregated store / category / chain planning (nearly unbiased) | Test set B (previously reused): WAPE 0.4176, bias +0.0006 |
| **M2-L1** | LightGBM-median comparison model: lowest validation RMSE and absolute bias | Fold 3: RMSE 3.7755, bias −0.0062 |
| **D3** | **Rejected** candidate under the frozen D35 rules | Fold 3: WAPE 0.4027 |

- **C4a definition.** C4a = w × PatchTST + (1 − w) × LightGBM-median, multiplied by volume-tercile factors. The frozen parameters are in `results\selection_p22.json`.
- **Test set B was reused.** Weeks 126–156 were scored in Phases 15–21. Those numbers are labelled "previously reused" and are not independent evidence. C4a's test-period forecasts are stored **unscored**.
- **Not accuracy.** 100 × (1 − WAPE) = 60.15 is a descriptive WAPE-based score, **not** standard forecasting accuracy.
- **Proposed and base-paper models.**
  - The proposed model M6 (MSTL-TFT-ETS) ran as a TFT in execution.
  - M7 is the M6 + LightGBM residual correction.
  - M5 (STL-DCSInformer-ETS) is the base paper.

## Folder structure
| Folder | Contents |
|---|---|
| `windows\` | Double-click launchers 1–5 |
| `app\` | Dashboard (`fmcg_dashboard.py`), setup/verify/forecast scripts, `env.bat` (CPU settings), `sha256sum` helper |
| `python\` | Bundled CPython 3.13.18 (win-64) with the pinned libraries |
| `src\`, `configs\`, `tests\`, `scripts\` | Project source code, frozen configuration, unit tests, executed training queues |
| `data\` | `raw\` (14 original CSVs, unchanged), `interim\`, `processed\`, `features\`, `decomposition_cache\` |
| `models\` | Trained model weights and LightGBM model files per model, seed and phase |
| `outputs\` | Original phase outputs: forecasts, metrics, statistics, figures, `p19`…`p23` |
| `results\` | Final comparison tables, selection files, forecast runs (see `results\README.md`) |
| `notebooks\` | Phase notebooks and `individual_models\` (17 executed per-model notebooks) |
| `integration_final\` | Final master notebook, thesis, PDFs, Excel files, confusion matrices, tables, figures |
| `reports\` | Phase reports, `deviations_log.md` (D12–D35), thesis text |
| `presentation\` | Slide deck (.pptx + PDF) and its build script |
| `docs\` | Frozen methodology v5, approvals, dashboard screenshots, original project README |
| `PowerBI_Data_Package\` | 26 CSVs, Power Query M, DAX, 7-page build guide, preview images (**no .pbix**) |
| `FINAL_SUBMISSION\` | The submission documents: thesis, PDFs, Excel files, final notebook |
| `deliverables\` | Earlier phase-plan and results PDFs |
| `dashboard\` | The original Phase 16–18 Streamlit app (8 tabs), kept for reference |

## Preservation
- **Raw data unchanged.** The 14 raw CSVs are byte-identical; each setup run checks them against `data\raw_checksums.sha256`.
- **No reruns.** Phase 23 was not rerun, frozen results were not changed, and no model was tuned on seen results.
- **Integrity.** `CHECKSUMS.sha256` lists the SHA-256 of every delivered project file outside `python\`.

The original project README is kept at `docs\README_original_project.md`. The packaging details and test evidence are in `DELIVERY_README.md`.
