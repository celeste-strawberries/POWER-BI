# Power BI Rebuild Checklist

## API refresh
- [x] Fix nullable API response fields in the BO1–BO5 imported summary tables.
- [ ] Refresh all five model tables in Power BI Desktop and confirm the null/type errors are gone.
- [ ] Confirm the API-backed score and training metadata is present and current.

## Model-page visuals
- [ ] Add API-backed notebook score, training details, and useful model metrics to each BO page.
- [ ] Fix blank, clipped, or inconsistent model visuals; keep BO5 aligned with the other BO pages.
- [ ] Verify each page against the refreshed API data.

## Report navigation
- [ ] Remove the empty BO1, BO2, and BO5 intro pages and redirect their module buttons.
- [ ] Verify navigation and page ordering in Power BI Desktop.

## Change workflow
- [x] Verify a clean GitHub clone opens in Power BI Desktop.
- [ ] Validate each focused change before committing and pushing it to its own feature branch.
