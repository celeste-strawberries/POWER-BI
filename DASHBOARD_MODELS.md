# Dashboard pages and implemented models

Scope: the Power BI project opened by [`RoadSafety_Integration.pbip`](./RoadSafety_Integration.pbip). This inventory is based on its report page definitions, semantic-model tables, and the ML scripts that populate those tables. Most existing pages display precomputed outputs; the new model pages are being wired to a Django API that reads the DW and returns scores at semantic-model refresh.

## All dashboard pages

There are 31 business pages across BO1–BO5 and two report tooltip pages.

| BO | Pages |
|---|---|
| BO1 · When, conditions & who | Module; 1 Overview & headlines; 2 When (temporal); 3 Conditions; 4 Who (demographics); Model insights |
| BO2 · Dangerous regions | Module; 1 Where; 2 Deprivation; 3 Risk score; 4 Urban vs rural; 5 Neighbourhoods; 6 Hotspots (DBSCAN); Model insights |
| BO3 · Anticipate risk | 1 Overview; 2 Severity trends; 3 Trends & drivers; 4 Forecast; 5 Year-over-year; Model insights |
| BO4 · Drivers & vehicles | 1 Driver profile; 2 Vehicle profile; 3 Severity & hotspots; 4 Manoeuvre & impact; 5 High-risk combinations; Model insights |
| BO5 · Police response | Module; 1 Overview; 2 Where; 3 When & which; Model insights |
| Report tooltips | Tooltip - Profile; Tooltip - Urban vs rural |

The page order and display names are defined in [`pages.json`](./RoadSafety_Integration.Report/definition/pages/pages.json).

## Models present in the dashboard

| BO | Implemented model / calculation | Dashboard use and source |
|---|---|---|
| **BO1** | **K-Modes (K=3)** groups collisions by categorical time, season, lighting, weather, surface, area, and severity features into named circumstance scenarios. **K-Means (K=2)** and **Ward hierarchical clustering (CAH, K=2)** produce local-authority network archetypes. A **weighted, non-spatial DBSCAN** result labels high-risk density regimes and extreme multi-hazard outliers. | Existing BO1 pages keep `ML_BO1_Crash_Scenario`, `ML_BO1_Network_Archetype`, and `ML_BO1_Model_Summary`. Model insights imports paginated K-Modes API scores into `ML_BO1_KModes_Scored` at refresh; the other BO1 analyses are unchanged. A local Azure-backed API test returned 98 scored of 100 rows (2 had incomplete features). Power BI refresh remains unverified. |
| **BO2** | **Geographic DBSCAN** clusters fatal/serious collision coordinates into hotspots. The existing council risk score remains an analytical/composite score, not a separately trained ML model. | The existing Hotspots page continues to use `ML_BO2_Hotspots` and `ML_BO2_Hotspot_Points`. The separate Model insights page imports `ML_BO2_DBSCAN_Scored` from the API at refresh; it uses nearest-core assignment from the fitted DBSCAN model, not a refit. Existing maps, hotspot tables, and risk-score visuals are not replaced. Reconcile historical batch counts with API assignments before operational comparison. |
| **BO3** | The existing **Seasonal ARIMA (SARIMA)** remains the report's forecast model. The notebook's **Extra Trees** delta regressor is shown separately as a candidate. | BO3 · 4 Forecast imports actuals, forecast, intervals, backtest, and holdout MAPE from `/api/v1/bo3/sarima-forecast/` into the existing `BO3_SARIMA_Forecast` semantic table. Model insights imports the API's 12-month 2024 Extra Trees one-step holdout into `ML_BO3_ExtraTrees_Holdout`; this is a comparison, not a future forecast. The artifact created for this migration trains through December 2024 and forecasts 2025; retrain after newer DW months are available. |
| **BO4** | Existing **Apriori association-rule mining** remains the high-risk-combination analysis. The notebook's **Ward CAH K=4** is added as a complementary vehicle-clustering candidate. | BO4 · 5 High-risk combinations and `ML_BO4_Rules` remain unchanged. Model insights imports nearest-neighbor cluster assignments into `ML_BO4_Ward_Clusters`; the added view does not replace Apriori rules or imply the clusters are causal. |
| **BO5** | Existing BO5 pages remain descriptive. The notebook's **tuned XGBoost** classifier is shown as a separate evaluation candidate. | Model insights imports 2024 holdout predictions into `ML_BO5_XGBoost_Holdout`; accuracy, precision, recall, and F1 are calculated over the imported rows. Existing attendance breakdown pages remain unchanged. The endpoint is holdout evaluation, not a future live-scoring feed. |

## Notebook artifacts available locally

The selected model artifacts are generated under the Git-ignored `blackberry-server/models/artifacts/` directory. BO2–BO5 are trained from read-only Azure DW extracts; BO1 was exported by its notebook. BO3 now has separate Extra Trees and SARIMA artifacts. The Django API exposes all five model routes. Power Query definitions are present for all five Model insights pages; a Power BI Desktop refresh has not yet been validated:

- **BO2:** geographic DBSCAN, `eps=0.1 km`, `min_samples=5`; 117,439 DW KSI locations, 1,213 clusters, 91.9% noise. Refit on current DW points for new cluster assignments.
- **BO3:** Extra Trees on monthly deltas; train through 2023, one-step holdout on 2024. DW coverage is only 2020–2024, so this does not reproduce the notebook's 1979-onward, 36-month experiment.
- **BO4:** Ward CAH K=4 in nine PCA dimensions; fitted on a 10,000-row sample, with a nearest-neighbor assignment extension. Its sampled silhouette (0.115) is not directly comparable with the notebook's 0.260 because the DW-compatible preprocessing/sample differs.
- **BO5:** tuned XGBoost; train through 2023, balanced 2024 holdout AUC 0.745. The balanced sample is not the real class prevalence, and `trunk_road_flag` is unavailable in the DW.

## Relevant model-output tables

- BO1: `ML_BO1_KModes_Scored` (Django API import), plus existing `ML_BO1_Crash_Scenario`, `ML_BO1_Network_Archetype`, `ML_BO1_Model_Summary`
- BO2: existing `ML_BO2_Hotspots`, `ML_BO2_Hotspot_Points`, plus API import `ML_BO2_DBSCAN_Scored`
- BO3: API-fed `BO3_SARIMA_Forecast` (SARIMA artifact), plus API import `ML_BO3_ExtraTrees_Holdout`
- BO4: existing `ML_BO4_Rules`, plus API import `ML_BO4_Ward_Clusters`
- BO5: API import `ML_BO5_XGBoost_Holdout`; existing descriptive measures and pages are unchanged

The table definitions are under [`RoadSafety_Integration.SemanticModel/definition/tables`](./RoadSafety_Integration.SemanticModel/definition/tables). The report page inventory is not a claim that every page contains a trained model; most pages are descriptive BI analysis.

The Django service, Azure SQL connection settings, model artifact exporter, and local/production setup are documented in [`blackberry-server`](../blackberry-server/README.md). Power BI imports API results at semantic-model refresh; slicers filter those imported rows and do not invoke the API per interaction. The local API URL works only from Desktop on the same machine; Power BI Service still needs a deployed HTTPS endpoint and configured credentials/network access.

## Power BI Service alarms

The **Model alarms** page has one numeric card per BO. A value of `1` means the summary has no source/scored rows, more than 5% of source rows are unscored, or the summary cache is older than 14 days; `0` means those checks pass. These are operational/data-freshness checks, not model-quality thresholds. After publishing, pin each card to a Power BI Service dashboard and create an alert for values above `0`. Enable semantic-model refresh-failure notifications separately to receive email if an API refresh fails.
