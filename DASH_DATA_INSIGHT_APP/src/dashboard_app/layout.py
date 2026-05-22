from dash import dcc, html
from plotly.graph_objects import Figure


def build_layout(title: str, scatter: Figure, boxplot: Figure) -> html.Div:
    return html.Div(
        [
            html.Header(
                html.H1(title),
                style={
                    "padding": "24px 32px 8px",
                    "borderBottom": "1px solid #e5e7eb",
                },
            ),
            html.Main(
                [
                    html.Section(
                        dcc.Graph(figure=scatter, config={"displayModeBar": True}),
                        style={"minWidth": 0},
                    ),
                    html.Section(
                        dcc.Graph(figure=boxplot, config={"displayModeBar": True}),
                        style={"minWidth": 0},
                    ),
                ],
                style={
                    "display": "grid",
                    "gridTemplateColumns": "repeat(auto-fit, minmax(320px, 1fr))",
                    "gap": "16px",
                    "padding": "24px 32px",
                },
            ),
        ],
        style={
            "fontFamily": "Arial, sans-serif",
            "color": "#111827",
            "backgroundColor": "#f9fafb",
            "minHeight": "100vh",
        },
    )
