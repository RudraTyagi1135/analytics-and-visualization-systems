from dash import Dash

from .charts import build_boxplot, build_scatter_plot
from .config import load_config
from .data import load_gapminder_data
from .layout import build_layout


def create_app() -> Dash:
    config = load_config()
    data = load_gapminder_data(config.data_path)
    year_data = data[data["year"] == config.default_year]

    scatter = build_scatter_plot(
        year_data,
        color=config.primary_color,
        template=config.template,
    )
    boxplot = build_boxplot(
        year_data,
        color=config.primary_color,
        template=config.template,
    )

    app = Dash(__name__)
    app.title = config.title
    app.config["APP_DEBUG"] = config.debug
    app.layout = build_layout(config.title, scatter, boxplot)
    return app
