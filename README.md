# Analytics and Visualization Systems

This workspace contains five small analytics projects that cover SQL analysis, data cleaning, interactive visualization, and lightweight web clients.

## Projects

| Project | Type | Main Tools | Entry Point |
| --- | --- | --- | --- |
| `DASH_DATA_INSIGHT_APP` | Dashboard | Dash, Plotly, Pandas | `python dashboard.py` |
| `IPL_API_FLASK` | REST API | Flask, Pandas, NumPy | `python app.py` |
| `IPL_ANALYTICS_WEB_CLIENT` | Web client | Flask, Jinja2, Requests | `python app.py` |
| `INTERACTIVE_DATA_VISUALIZATION_PLOTLY` | Notebook | Plotly, Pandas, Jupyter | `plotly_practice.ipynb` |
| `MYSQL_LAPTOP_DATA_PIPELINE` | SQL pipeline | MySQL | `sql/01_data_cleaning.sql` |
| `FOOD_DELIVERY_SQL_ANALYSIS` | SQL analysis | MySQL | `SQL_CASE_STUDY.sql` |

## Repository Layout

```text
analytics-and-visualization-systems/
|-- DASH_DATA_INSIGHT_APP/
|-- FOOD_DELIVERY_SQL_ANALYSIS/
|-- INTERACTIVE_DATA_VISUALIZATION_PLOTLY/
|-- IPL_API_FLASK/
|-- IPL_ANALYTICS_WEB_CLIENT/
|-- MYSQL_LAPTOP_DATA_PIPELINE/
`-- README.md
```

## Architecture Principles

- Keep data, model or analysis logic, and API or UI layers separate.
- Use `config.yaml` for runtime settings in Python apps.
- Avoid hardcoded paths by resolving files relative to each project root.
- Keep SQL scripts ordered and reproducible.
- Keep each project deployable or portable as an independent unit.

## Quick Start

### Dash Dashboard

```bash
cd DASH_DATA_INSIGHT_APP
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python dashboard.py
```

Open `http://127.0.0.1:8050/`.

### IPL Web Client

Start the API first:

```bash
cd IPL_API_FLASK
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

Then start the client from the workspace root in another terminal:

```bash
cd IPL_ANALYTICS_WEB_CLIENT
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

Open `http://127.0.0.1:7000/`. The companion IPL Analytics API must be running at the `api.base_url` configured in `config.yaml`.

### Plotly Notebook

```bash
cd INTERACTIVE_DATA_VISUALIZATION_PLOTLY
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
jupyter notebook
```

Open `plotly_practice.ipynb`.

### SQL Projects

Use MySQL Workbench or the MySQL CLI, create/import the expected schemas, and run the SQL files in the order documented in each project README.

## Data and Assets

- CSV datasets are stored inside their owning project folders.
- Dashboard screenshots are stored in `DASH_DATA_INSIGHT_APP/assets`.
- The food delivery schema reference is stored as `FOOD_DELIVERY_SQL_ANALYSIS/zomato-schema.xlsx`.

## AWS Deployment Direction

These projects are not yet packaged as AWS services, but the structure supports that direction:

- Dash and Flask apps can be containerized and deployed on ECS, App Runner, or Elastic Beanstalk.
- CSV assets can move to S3 with paths configured through `config.yaml`.
- SQL datasets can move to RDS MySQL.
- Future ML inference services should log all predictions to a durable store such as CloudWatch Logs, S3, DynamoDB, or RDS.

## Maintenance Notes

- Install dependencies per project instead of mixing all packages into one environment.
- Keep configuration outside source modules.
- Do not commit `.venv`, `__pycache__`, notebook checkpoints, or local IDE workspace files.
