# Road Safety - Power BI integration

This workspace contains the integrated Power BI project and the Python scripts used
to prepare and load the ML tables.

## Requirements

- Windows
- [uv](https://docs.astral.sh/uv/getting-started/installation/)
- ODBC Driver 17 or 18 for SQL Server
- SQL Server database `DW_RoadSafety`
- Power BI Desktop

## Setup

From the repository root:

```powershell
uv sync
uv python pin 3.14
```

`uv sync` creates the project `.venv` and installs the dependencies declared in
`pyproject.toml`. The lock file `uv.lock` makes repeated installs reproducible.

## Open the Power BI project

Open `RoadSafety_Integration.pbip` in Power BI Desktop. After a successful refresh,
save the project; Power BI Desktop keeps the imported model data in the local,
Git-ignored `RoadSafety_Integration.SemanticModel/.pbi/cache.abf` cache. Reopening
the saved project should reuse that data. Only choose **Refresh** when you want to
import newer model outputs; model pages now import compact summaries from the
Blackberry service instead of every row-level prediction. Before refreshing these
tables, update their server-side summaries from the service's `/test/` model pages
or `manage.py refresh_model_summaries`. The initial full scoring still reads the
DW and can take time, but Power BI no longer downloads hundreds of megabytes of
individual collision results. The local Power BI cache is not included in Git and
must be rebuilt on another machine.

The scripts use `localhost` and Windows authentication by default. Pass
`--server`, `--database`, `--auth`, `--user`, or `--password` where supported
when connecting to another SQL Server instance.

## Connect Power BI to Azure SQL

The report reads the `DW_RoadSafety` database on `dw-project-bg.database.windows.net`.
In Power BI Desktop, set the `ServerName` parameter to that server, then refresh.
When prompted, choose **Database** authentication and enter username `dw-project`
and the password in the credential dialog. If Power BI reuses old credentials,
update them under **File → Options and settings → Data source settings**.

Do not put the SQL password in this repository or in the `.pbip` files.

## Run ML scripts with uv

```powershell
uv run sources/BO1_ml/scripts/run_bo1_unsupervised_pipeline.py
uv run sources/BO2_ml/bo2_dbscan.py
uv run sources/BO3/forecast_bo3.py
uv run sources/BO4_ml/bo4_apriori.py
```

Synthetic/demo modes are available for BO2 and BO4:

```powershell
uv run sources/BO2_ml/bo2_dbscan.py --demo --no-sql
uv run sources/BO4_ml/bo4_apriori.py --demo --no-sql
```

See [README_INTEGRATION.md](README_INTEGRATION.md) for the report and module details.