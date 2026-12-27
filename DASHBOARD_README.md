# Dashboard — FMCG Sales Forecasting

The dashboard is a local Streamlit app, `app/fmcg_dashboard.py`. It reads the saved project results only: it does not train, retune or score anything, and it never reads actual sales of test weeks 126–156 for evaluation.

## Start
- **Windows:** double-click `windows\2_run_dashboard.bat` (run `windows\1_setup.bat` once before). The browser opens http://localhost:8501. Keep the black window open; close it to stop the dashboard.
- **Command line** (any OS, with the project Python):
  `python -m streamlit run app/fmcg_dashboard.py --server.headless true`

## Pages
| Page | Content | Data |
|---|---|---|
| 1 Executive Overview | Data totals; C4a fold-3 metrics; model roles; actual vs forecast (horizon 1) | Validation fold 3 |
| 2 Sales Analysis | Units by week, month and year; by category and store; top and bottom products | Weeks 1–156 recorded units |
| 3 Forecast Analysis | Actual vs forecast and WAPE by horizon; filters for model, horizon and category | Validation fold 3 |
| 4 Store × Category Analysis | C4a metrics per series; volume terciles; best and worst series; series chart | Validation fold 3 |
| 5 Demand and Zero Sales | Zero and missing classes, item coverage, data-quality facts | Phases 5–8 outputs |
| 6 Model Comparison | Validation table (decision basis); test set B (*previously reused*); best model per level | Validation and reused test |
| 7 Demand Classification | Low / Medium / High confusion matrices and precision, recall, F1 (supplementary) | Validation fold 3 |

The sidebar always shows the model roles:
- **C4a** — selected for store × category weekly WAPE.
- **ENS21** — recommended for aggregated planning.
- **M2-L1** — comparison model with the lowest validation RMSE and bias.
- **D3** — rejected.

## Data used
- `PowerBI_Data_Package/data/`, which is shared with Power BI.
- `results/tables/`.
- `outputs/p23/`.

All of these files are listed in `CHECKSUMS.sha256`. `windows\4_verify.bat` renders all 7 pages automatically, using Streamlit's AppTest.

Screenshots of the actual dashboard are in `docs/dashboard_screenshots/`.

**Not included in the dashboard:**
- forecasts of true demand;
- a production forecasting service;
- any new scoring of test weeks.

The original Phase 16 dashboard (`dashboard/app.py`, 8 tabs) is kept for reference.
