from dataclasses import dataclass
from pathlib import Path

import yaml


PROJECT_ROOT = Path(__file__).resolve().parents[2]
CONFIG_PATH = PROJECT_ROOT / "config.yaml"


@dataclass(frozen=True)
class DashboardConfig:
    title: str
    debug: bool
    data_path: Path
    default_year: int
    primary_color: str
    template: str


def load_config(path: Path = CONFIG_PATH) -> DashboardConfig:
    with path.open("r", encoding="utf-8") as config_file:
        raw = yaml.safe_load(config_file) or {}

    app_config = raw.get("app", {})
    data_config = raw.get("data", {})
    chart_config = raw.get("charts", {})

    data_path = PROJECT_ROOT / data_config.get("gapminder_csv", "gapminder.csv")

    return DashboardConfig(
        title=app_config.get("title", "Gapminder Dashboard"),
        debug=bool(app_config.get("debug", False)),
        data_path=data_path,
        default_year=int(data_config.get("default_year", 2007)),
        primary_color=chart_config.get("primary_color", "#3176B1"),
        template=chart_config.get("template", "ggplot2"),
    )
