import pandas as pd
import plotly.graph_objects as go


def build_scatter_plot(data: pd.DataFrame, color: str, template: str) -> go.Figure:
    figure = go.Figure(
        data=[
            go.Scatter(
                x=data["gdpPercap"],
                y=data["lifeExp"],
                mode="markers",
                marker={"color": color, "size": 9, "opacity": 0.8},
                text=data["country"],
                hovertemplate=(
                    "<b>%{text}</b><br>"
                    "GDP per capita: %{x:,.0f}<br>"
                    "Life expectancy: %{y:.1f}<extra></extra>"
                ),
            )
        ]
    )
    figure.update_layout(
        title="GDP per Capita vs Life Expectancy",
        xaxis_title="GDP per capita",
        yaxis_title="Life expectancy",
        template=template,
    )
    return figure


def build_boxplot(data: pd.DataFrame, color: str, template: str) -> go.Figure:
    figure = go.Figure(
        data=[
            go.Box(
                x=data["lifeExp"],
                name="Life expectancy",
                marker_color=color,
                boxmean=True,
            )
        ]
    )
    figure.update_layout(
        title="Life Expectancy Distribution",
        xaxis_title="Life expectancy",
        template=template,
    )
    return figure
