# Django embed report

This is a separate, sidebar-free report for the Django viewer. The original
`RoadSafety_Integration.pbip` report remains unchanged and keeps its Power BI
sidebar for teacher review.

## Open and publish

1. Open `RoadSafety_Embed.pbip` in Power BI Desktop.
2. Confirm that the report connects to the shared model at
   `../../RoadSafety_Integration.SemanticModel` and that the pages render.
3. Publish this project as a **separate report** in Power BI Service; do not
   overwrite the teacher-facing report.
4. In the published embed report, choose **File > Embed report > Website or
   portal**. Put its secure embed URL in the Django app's local
   `POWERBI_EMBED_URL` setting, then restart Django.

All mapped page names are preserved for Django navigation. The 28 pages that
had the custom sidebar have had those visuals removed, their content shifted
left, and their canvas resized to 1280×720. The `bo_alerts` page and tooltip
pages are unchanged. The semantic model is shared rather than copied.

This folder is a separate report definition, not an automatically synchronized
view of the teacher report. If report visuals change, make and validate the
corresponding changes in both projects.
