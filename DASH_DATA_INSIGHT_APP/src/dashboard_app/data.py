from pathlib import Path

import pandas as pd


REQUIRED_COLUMNS = {"country", "continent", "year", "lifeExp", "pop", "gdpPercap"}


def load_gapminder_data(path: Path) -> pd.DataFrame:
    data = pd.read_csv(path)
    missing_columns = REQUIRED_COLUMNS.difference(data.columns)
    if missing_columns:
        missing = ", ".join(sorted(missing_columns))
        raise ValueError(f"Gapminder data is missing required columns: {missing}")

    return data
