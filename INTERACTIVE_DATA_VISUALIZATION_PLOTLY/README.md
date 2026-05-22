# Interactive Data Visualization with Plotly

A notebook-based Plotly project for practicing exploratory data analysis and interactive visualization with Plotly Graph Objects and Plotly Express.

## Project Structure

```text
INTERACTIVE_DATA_VISUALIZATION_PLOTLY/
|-- plotly_practice.ipynb
|-- requirements.txt
|-- LICENSE
`-- README.md
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python -m ipykernel install --user --name plotly-practice
```

## Run

```bash
jupyter notebook
```

Open `plotly_practice.ipynb` and run the notebook cells.

## Topics Covered

- Plotly Graph Objects basics.
- Plotly Express charts.
- Scatter, line, bar, histogram, and animated charts.
- Built-in datasets such as Gapminder, Iris, and Tips.
- Multi-dimensional encodings with color, size, hover labels, and animation.

## Notes

- Dependencies are kept in `requirements.txt`.
- The notebook is for interactive exploration; reusable dashboard logic lives in `DASH_DATA_INSIGHT_APP`.
