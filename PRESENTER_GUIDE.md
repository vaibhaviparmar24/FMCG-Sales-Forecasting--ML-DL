# Presenter guide — FMCG Sales Forecasting (viva / final presentation)

**Materials**
- **Slides:** `presentation/FMCG_Sales_Forecasting_Final_Presentation.pptx`, with speaker notes. A PDF copy is next to it.
- **Live demo:** the dashboard; allow about 10–15 minutes. Setup steps are in `START_HERE.html`.

**Before the day**
- At least one day before, on the presentation laptop, run `windows\1_setup.bat`, then `windows\4_verify.bat`.
- Present the live demo only if verification ends with `RESULT: ALL CHECKS PASSED`.
- On the day, start the dashboard with `windows\2_run_dashboard.bat`. If it fails, present from the slides; they contain the same saved figures.

## The five sentences to get right
1. **What is forecast.**
   - Weekly **recorded** sales units for 1,400 store × category series, 1–12 weeks ahead, from the provided FMCG transactional dataset (origin unverified).
   - The item export is truncated, so 6.36 % of orders have no item rows. This is recorded sales, not true demand.
2. **Selected model.**
   - **C4a** is selected for the store × category weekly WAPE objective.
   - Validation fold 3: WAPE 0.4028, MAE 2.918, RMSE 3.786. Pooled folds 2–3: WAPE 0.3985.
3. **Recommended model for planning.**
   - C4a under-forecasts small series, so **ENS21** is recommended for store, category and chain totals.
   - It is nearly unbiased: test set B WAPE 0.4176, bias +0.0006, and about 0.02 WAPE at chain level.
   - **M2-L1** has the lowest validation RMSE and bias. **D3** was **rejected**.
4. **Evidence status.**
   - Validation folds are the basis of every decision.
   - Test set B (weeks 126–156) was **reused** in Phases 15–21, so it is documentation, not independent proof.
   - C4a's test-period forecasts are stored unscored.
5. **Proposed model and base paper.**
   - The proposed MSTL-TFT-ETS (M6) ran as a TFT, because no seasonality qualified.
   - It beat the base paper (M5, which was worse than seasonal naive) but not PatchTST (M4).
   - 60.15 = 100 × (1 − WAPE) is a descriptive score, **not accuracy**.

## Suggested demo flow (dashboard pages)
| Step | Page | What to show | What to say |
|---|---|---|---|
| 1 | **1 Executive Overview** | The data cards (140 stores, 200 products, 10 categories), the C4a metrics, the blue info box and the actual vs forecast chart | "C4a is selected for the detailed WAPE objective; ENS21 is the unbiased forecast for totals. 60.15 is descriptive, not accuracy." |
| 2 | **2 Sales Analysis** | Filter one year and one category, then one store | "These are recorded units. Missing weeks are masked, never zero." |
| 3 | **3 Forecast Analysis** | Default models (C4a, ENS21, M2-L1, M4, M6), then set horizon 1, then 12 | "Validation fold 3, the same rows for every model. Error rises only slightly with the horizon." |
| 4 | **4 Store × Category Analysis** | The tercile filter set to *low*, then one store × category series | "C4a's gain comes partly from scaling small series down: low-tercile bias is about −0.10. That is why it is not used for totals." |
| 5 | **5 Demand and Zero Sales** | Zero-sales share and the data-quality table | "6.36 % of orders lack items. No store closure or stock-out is claimed." |
| 6 | **6 Model Comparison** | The validation table, then the test-set-B table labelled *previously reused*, then the best model per level | "Decisions come from validation. Test B is documentation. ENS21 is best at every aggregated level." |
| 7 | **7 Demand Classification** | The C4a confusion matrix, then switch to M5 | "This is supplementary. Thresholds come from training weeks only: Low ≤ 4, Medium 5–8, High > 8." |

Optional: run `windows\3_run_forecast.bat` before the talk. It shows that the saved models reproduce the frozen forecasts (max difference about 2e-7) without retraining.

## Questions you may be asked
- **"D3 has a lower WAPE (0.4027) than C4a (0.4028). Why not choose D3?"**
  - The difference is −0.0001 on fold 3 and +0.00002 on fold 2, and its confidence interval includes 0.
  - D3 also failed the pre-registered bias guard (low-tercile bias below −0.10), so the D35 rules rejected it.
- **"Why is accuracy only about 60 %?"**
  - 60.15 is 100 × (1 − WAPE). It is a descriptive score, not a standard accuracy measure.
  - At store × category × week the series are small and noisy (MAE about 2.9 units).
  - Aggregated to chain level, the ENS21 WAPE is about 0.02.
- **"Was the test set used for tuning?"**
  - Test set B was scored in Phases 15–21 and influenced later choices, which is why it is labelled *previously reused*.
  - Phases 22–23 used validation folds only and stored C4a's test forecasts unscored.
  - Real confirmation needs new weeks after week 156.
- **"Why did the base paper's model do badly?"**
  - Its decomposition relies on strong seasonality and long history.
  - With about 2.4 years of weekly data, no seasonal period qualified. M5 was worse than seasonal naive (validation WAPE 0.612 vs 0.581).
- **"Is the proposed model implemented?"**
  - Yes, as executed: M6 is trained and saved for 3 seeds. Because MSTL found no eligible period, it ran as a TFT.
  - The designed-versus-executed difference is documented in `Proposed_Model_Architecture_and_Methodology.pdf` and the deviations log.
- **"Can it be used for ordering stock?"**
  - Not as it stands. It forecasts recorded sales from an incomplete export, it has no inventory data, and it has not been confirmed on new weeks.
- **"Where is the Power BI file?"**
  - No `.pbix` was created, because Power BI Desktop was not available. A fake file was not produced.
  - The data package, M code, DAX and a 7-page build guide are in `PowerBI_Data_Package\`.

## If something goes wrong
- **The browser does not open.** Go to http://localhost:8501 yourself and keep the black window open.
- **Setup or verification fails.** Read `setup_report.txt` or `verify_report.txt`. Re-extract the ZIP to `C:\FMCG` if files are missing.
- **The dashboard is slow on the first start.** Wait 30 seconds and refresh. Close other programs.
