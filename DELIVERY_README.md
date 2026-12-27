# Delivery notes — FMCG_Sales_Forecasting_Ready_To_Run.zip

This is the complete FMCG Sales Forecasting project, Phases 1–23: code, data, trained models, outputs, documents and a bundled Windows Python. This file states what the package contains, what was changed for packaging, what was left out and why, and exactly how it was tested.

| If you want to… | Open |
|---|---|
| Set up and run the project on Windows (non-technical) | `START_HERE.html` |
| Present the project | `presentation/FMCG_Sales_Forecasting_Final_Presentation.pptx` (with speaker notes; PDF copy alongside) and `PRESENTER_GUIDE.md` |
| Know what was built, the results, the limitations and the open checks | `reports/FINAL_PROJECT_REPORT.md` |
| Use the dashboard | `DASHBOARD_README.md` |
| Read the full thesis | `FINAL_SUBMISSION/FMCG_Sales_Forecasting_Final_Thesis.pdf` |
| Check the package | Windows: `windows\4_verify.bat` after setup. Linux / macOS: `sha256sum -c CHECKSUMS.sha256` in the project folder |

**Status and labels**
- **The research work is complete. The system is not production software.** It forecasts recorded units from an incomplete export, not true demand.
- **Windows testing.** The Windows package was tested under Wine 9.0, not yet on a real Windows computer (open check 1 in the final report).
- **Model roles.** C4a is selected for store × category weekly WAPE, ENS21 is recommended for aggregated planning, M2-L1 is the comparison model with the lowest validation RMSE and bias, and D3 was rejected.
- **Evidence status.** Validation results decide; test set B is *previously reused*. 100 − WAPE is a descriptive score, not accuracy.

## 1. What the ZIP contains
The ZIP extracts to a single folder, `fmcg_sales_forecasting\`. The short name keeps Windows paths under the 260-character limit when extracted to a short location such as `C:\FMCG`.

| Requested item | Where it is |
|---|---|
| START_HERE.html, README.md, DELIVERY_README.md, DASHBOARD_README.md, PRESENTER_GUIDE.md, CHECKSUMS.sha256, requirements.txt, pyproject.toml | Top level |
| Slide deck (.pptx + PDF, speaker notes) and its build script | `presentation\` |
| Final project report | `reports\FINAL_PROJECT_REPORT.md` |
| `windows\1_setup.bat`, `2_run_dashboard.bat`, `3_run_forecast.bat`, `4_verify.bat` | `windows\`, plus the extra `5_open_notebook.bat` |
| All source code and model code | `src\` (models, evaluation, p22, p23, final), `app\`, `dashboard\`, `tests\`, `scripts\`, `configs\` |
| Final notebook | `integration_final\FMCG_Sales_Forecasting_Final_Notebook.ipynb`, also in `FINAL_SUBMISSION\` |
| Separate individual model notebooks | `notebooks\individual_models\Model_01_M1.ipynb` … `Model_17_D3.ipynb` (17 notebooks, executed with 0 errors) |
| 14 raw CSV files, unchanged | `data\raw\` (checked against `data\raw_checksums.sha256` at every setup) |
| Processed data and features | `data\interim\`, `data\processed\`, `data\features\`, `data\decomposition_cache\` |
| Trained models | `models\`: 199 PyTorch weight files (`final.pt` / `best.pt`) and 20 LightGBM `model.txt` files, all load-tested |
| Predictions / forecast CSVs | `outputs\forecasts\` (all phases); validation forecasts in `integration_final\Individual_Model_Outputs\` |
| Graphs | `outputs\figures\`, `integration_final\figures\`, `integration_final\diagrams\` |
| Comparison results | `results\`, `integration_final\tables\`, `integration_final\Final_Results_CSV\`, `Final_Model_Results.xlsx` |
| Confusion matrices | `integration_final\Confusion_Matrix_Outputs\`, `Confusion_Matrix_Results.xlsx`, `Demand_Classification_Confusion_Matrices.pdf` |
| Phase notebooks, reports, documentation | `notebooks\`, `reports\`, `docs\`, `deliverables\` |
| Deviations log D12–D35 | `reports\deviations_log.md` |
| Thesis, PDFs, Excel files | `integration_final\` and `FINAL_SUBMISSION\` |
| Power BI data package | `PowerBI_Data_Package\` (26 CSVs, Power Query M, DAX, build guide, design preview, 7 preview images) |
| Local dashboard | `app\fmcg_dashboard.py` (7 pages); screenshots in `docs\dashboard_screenshots\` |
| Python environment | `python\`: CPython 3.13.18 for Windows x64 with 166 pinned packages, already installed |

## 2. Model status
Every model listed in `results\validation_comparison_final.csv` was trained or computed, and its forecasts are saved.

**Original models M1–M7.**
- M5 (STL-DCSInformer-ETS) is the base paper.
- M6 is the proposed MSTL-TFT-ETS. **As executed it ran as a TFT.** The designed-versus-executed difference is documented in `Proposed_Model_Architecture_and_Methodology.pdf` and the deviations log.

**Variants and ensembles.** M2-P19, M3-P19, ENS19, ENS19-EQ, M2-L1, ENS21, ENS21-REC, M4-REC, C4a and D3.

**Final roles.**
- C4a is selected for store × category weekly WAPE.
- ENS21 is recommended for aggregated planning.
- M2-L1 is the comparison model with the lowest validation RMSE and bias.
- D3 was **rejected**.

## 3. What was added or changed for this package
Only packaging files were added. No research file was edited.

**New files.**
- `windows\*.bat` and `app\` (env.bat, setup_check.py, verify.py, run_forecast.py, fmcg_dashboard.py, the `bin\sha256sum` helper).
- `python\`.
- `requirements-windows.txt` and `pyproject.toml`.
- START_HERE.html, README.md, this file, DASHBOARD_README.md, PRESENTER_GUIDE.md, `presentation\`, `reports\FINAL_PROJECT_REPORT.md`, `results\`, `notebooks\individual_models\`, `docs\dashboard_screenshots\`.
- `CHECKSUMS.sha256`.
- `src\final\make_model_notebooks.py`, which generated the individual model notebooks.

**Moved or renamed.**
- `integration_final\PowerBI\` is shipped as `PowerBI_Data_Package\`. It is identical and not duplicated.
- The original project README is at `docs\README_original_project.md`.

**Kept unchanged.**
- `requirements.txt` is the original Phase 4 file. `requirements-windows.txt` is the complete Windows lock that the bundled Python matches exactly.
- The original `setup_environment.bat`, `requirements-lock.txt` and `README_ENVIRONMENT.md` are kept as historical project files. The new `windows\` launchers replace them for normal use.

**The `sha256sum` helper.** The project's checksum guard calls the GNU `sha256sum` tool, which Windows does not have. A small helper that gives the same results is placed first on PATH by `app\env.bat`, so the original code runs unmodified.

**Research results were not touched.**
- Phase 23 was not rerun, frozen results were not changed, and no model was tuned.
- Test weeks 126–156 are not read or scored by any launcher. `3_run_forecast.bat` produces forecasts for those weeks from the saved models and compares them only with the **saved forecasts**, never with actual sales.

## 4. What was deliberately left out
| Excluded | Reason |
|---|---|
| `ckpt.pt` training checkpoints | They hold optimiser state only, for resuming training. The final and best weights are included and enough for every forecast |
| `models\smoke\` | Throw-away environment smoke-test models from Phase 4 |
| `__pycache__`, `.pytest_cache`, `.venv`, `.pyc`, the Jupyter runtime | Caches, rebuilt automatically |
| `deliverables\FMCG_Sales_Forecasting_Complete_Project.zip`, the earlier final-project ZIP and its reassembly notes | Older packages, superseded by this ZIP |
| `integration_final\FMCG_Sales_Forecasting_ALL_CODE.py`, `src\final\make_single_file.py` | An unfinished single-file experiment that was not completed; excluded rather than shipped half-done |
| `FINAL_SUBMISSION\supplementary\` | Duplicates of folders already in `integration_final\` and `PowerBI_Data_Package\` |
| `.exe` launcher stubs in `python\Scripts\` (pip, jupyter, streamlit, ...) | Not used. All launchers call `python.exe -m …`, and the stubs contain build-machine paths |

## 5. Internet and offline use
- **Normal use is fully offline.** Python and all pinned libraries are pre-installed in `python\`, so setup, the dashboard, forecasts, verification and Jupyter need no internet.
- **Internet is needed only in two fallback cases:**
  1. If the library check fails, setup tries to repair the libraries from PyPI.
  2. If `python\` is missing, setup looks for a Python 3.13 already installed on the PC (python.org), creates `.venv` and installs `requirements-windows.txt` from PyPI, which takes 10–30 minutes.
- **Power BI Desktop** is a separate free download from Microsoft.

## 6. How it was tested (honest disclosure)
**A native Windows 10/11 PC was not available.** All Windows testing was done by running the actual Windows binaries (the bundled `python.exe`, the win_amd64 wheels and `cmd.exe` running the `.bat` files) under **Wine 9.0** on Linux. Wine reports Windows 10 (10.0.19043).

**Results under Wine, in the final folder layout:**
- `1_setup.bat`: all checks OK.
  - Python 3.13.18 bundled; 166 pinned packages at the exact versions; 21 key libraries import.
  - PyTorch 2.15.0+cpu forward pass with 2 threads and no CUDA; LightGBM 4.7.0 training test.
  - 12 key files present; approved checksums plus the 14 raw files OK.
  - C4a fold-3 WAPE recomputed from saved forecasts = 0.4028.
- `3_run_forecast.bat`: the saved models reproduced the saved forecasts.
  - LightGBM: max difference 0.
  - PatchTST: max difference 1.9e-6.
  - C4a versus the frozen forecasts: max difference 2.4e-7; 428,400 rows.
- `4_verify.bat`: **ALL CHECKS PASSED**.
  - 199 PyTorch and 20 LightGBM models load.
  - 47 test-period and 15 validation forecast files are complete.
  - 27 notebooks have no stored errors.
  - All files in the package manifest are identical.
  - All 7 dashboard pages render.
  - The 36 unit tests pass.
- `2_run_dashboard.bat`: the Streamlit server started; the health check answered `ok` and the page returned HTTP 200.
- `5_open_notebook.bat`: the Jupyter server started and opened the final notebook. A kernel started with the bundled Python and imported torch 2.15.0, LightGBM 4.7.0 and pandas 3.1.1.
- **The final master notebook** executed end-to-end with the bundled Windows Python with 0 errors (tested in the earlier package layout, before the folders were renamed).

**Wine-only workarounds** were used during testing: DLL overrides and `KMP_AFFINITY=disabled`, which `env.bat` also sets. They are not needed on real Windows.

**Bug found and fixed in testing.** In a `.bat` file, the characters `->` inside an `echo` line created a stray file. All launchers were checked for this.

**What remains untested.**
- A real Windows 10/11 machine.
- Windows Defender / SmartScreen behaviour.
- The automatic browser opening; in the build environment no desktop browser was available.
- The internet fallback path (`.venv` + pip).

If something fails on your laptop, `setup_report.txt` or `verify_report.txt` names the exact check.

## 7. Power BI
**No `.pbix` file is included.** Power BI Desktop was not available in the build environment, and a fake or empty PBIX was not created. `PowerBI_Data_Package\PowerBI_Build_Guide.pdf` describes how to build the 7-page report, using the M code and DAX measures provided; it takes about 30–60 minutes. `Dashboard_Design_Preview.pdf` and `preview_1–7.png` are Python renderings of the same data, not Power BI screenshots.

## 8. Integrity
`CHECKSUMS.sha256` lists the SHA-256 of every delivered project file outside `python\`. `windows\4_verify.bat` checks them. The SHA-256 of the ZIP itself is given next to the download.
