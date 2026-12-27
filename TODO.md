# Power BI Rebuild Checklist

## API refresh
- [x] Fix nullable API response fields in the BO1–BO5 imported summary tables.
- [x] Refresh all five model tables in Power BI Desktop and confirm the null/type errors are gone.
- [ ] Confirm the API-backed score and training metadata is present and current.

## Sidebar highlights
- [x] Set the active BO module highlight to match the current page across all 31 BO pages.
- [x] Restore the correct BO-specific subpage links and module labels on all five Model Insights pages.
- [x] Remove the stale Conditions fill and position Model Insights directly after the submenu.
- [x] Replace the broken question-mark prefix on the Model Insights button.
- [x] Verify the sidebar highlights in Power BI Desktop.

## Model-page visuals
- [ ] Add API-backed notebook score, training details, and useful model metrics to each BO page.
- [x] Fix the BO2 DBSCAN visual and confirm it renders correctly in Power BI Desktop.
- [x] Standardize BO5 page headers and Model Insights spacing.
- [ ] Verify visual consistency across all BO5 pages in Power BI Desktop.
- [ ] Fix remaining blank, clipped, or inconsistent model visuals; keep BO5 aligned with the other BO pages.
- [ ] Verify each page against the refreshed API data.

## Report navigation
- [x] Remove the empty BO1, BO2, and BO5 intro pages and redirect their module buttons.
- [ ] Verify navigation and page ordering in Power BI Desktop.

## Change workflow
- [x] Verify a clean GitHub clone opens in Power BI Desktop.
- [ ] Validate each focused change before committing and pushing it to its own feature branch.
