# Dash Data Insight App

A Dash and Plotly dashboard for exploring the Gapminder dataset. The dashboard compares GDP per capita with life expectancy and shows the distribution of life expectancy for a configured year.

## Architecture

```text
gapminder.csv
  -> data loader
  -> chart builders
  -> Dash layout
  -> browser
```

The app is split into small modules under `src/dashboard_app` so data loading, chart creation, layout, and configuration are separate.

## Project Structure

```text
DASH_DATA_INSIGHT_APP/
|-- dashboard.py
|-- config.yaml
|-- gapminder.csv
|-- requirements.txt
|-- assets/
|   |-- boxplot.png
|   |-- dashboard_full.png
|   `-- scatter_plot.png
`-- src/
    `-- dashboard_app/
        |-- __init__.py
        |-- charts.py
        |-- config.py
        |-- data.py
        `-- layout.py
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## Configuration

Edit `config.yaml` to change the dataset path, default year, title, or chart style.

```yaml
app:
  title: Gapminder Data Insight Dashboard
  debug: true

data:
  gapminder_csv: gapminder.csv
  default_year: 2007
```

## Run

```bash
python dashboard.py
```

Open:

```text
http://127.0.0.1:8050/
```

## Included Visuals

- Scatter plot: GDP per capita vs life expectancy
- Box plot: life expectancy distribution

## Future Improvements

- Add Dash callbacks for year and continent filters.
- Add prediction overlays from a trained model.
- Package the app for AWS deployment behind an application load balancer or container service.
