from typing import Any

import requests
from flask import Blueprint, render_template, request

from .api import IPLApiClient


def create_blueprint(api_client: IPLApiClient) -> Blueprint:
    blueprint = Blueprint("ipl_client", __name__)

    @blueprint.route("/")
    def home() -> str:
        teams, error = _load_teams(api_client)
        return render_template("index.html", teams=teams, result=None, error=error)

    @blueprint.route("/teamvteam")
    def team_vs_team() -> str:
        team1 = request.args.get("team1", "").strip()
        team2 = request.args.get("team2", "").strip()
        teams, teams_error = _load_teams(api_client)

        if not team1 or not team2:
            return render_template(
                "index.html",
                teams=teams,
                result=None,
                error="Please select two teams.",
                selected_team1=team1,
                selected_team2=team2,
            )

        if team1 == team2:
            return render_template(
                "index.html",
                teams=teams,
                result=None,
                error="Please select two different teams.",
                selected_team1=team1,
                selected_team2=team2,
            )

        try:
            result: dict[str, Any] = api_client.compare_teams(team1, team2)
        except requests.RequestException:
            return render_template(
                "index.html",
                teams=teams,
                result=None,
                error="Failed to fetch team comparison.",
                selected_team1=team1,
                selected_team2=team2,
            )

        return render_template(
            "index.html",
            teams=teams,
            result=result,
            error=teams_error,
            selected_team1=team1,
            selected_team2=team2,
        )

    return blueprint


def _load_teams(api_client: IPLApiClient) -> tuple[list[str], str | None]:
    try:
        teams = api_client.get_teams()
    except requests.RequestException:
        return [], "Failed to fetch teams."

    if not teams:
        return [], "No teams found."

    return teams, None
