@echo off
cd /d "%~dp0"
set SERVER=localhost
echo === BO2 DBSCAN hotspots (server %SERVER%) ===
cd /d "%~dp0..\.."
where uv >nul 2>nul || (echo uv is not installed. Install uv: https://docs.astral.sh/uv/getting-started/installation/ & pause & exit /b)
uv sync
if errorlevel 1 (echo === uv sync FAILED === & pause & exit /b)
uv run sources/BO2_ml/bo2_dbscan.py --server "%SERVER%"
if errorlevel 1 uv run sources/BO2_ml/bo2_dbscan.py --server "%SERVER%" --driver "ODBC Driver 18 for SQL Server"
echo === Finished ===
pause
