from typing import Any

import requests


class IPLApiClient:
    def __init__(self, base_url: str, timeout_seconds: int) -> None:
        self.base_url = base_url.rstrip("/")
        self.timeout_seconds = timeout_seconds

    def get_teams(self) -> list[str]:
        response = requests.get(
            f"{self.base_url}/api/teams",
            timeout=self.timeout_seconds,
        )
        response.raise_for_status()
        teams = response.json().get("teams", [])
        return sorted(str(team) for team in teams)

    def compare_teams(self, team1: str, team2: str) -> dict[str, Any]:
        response = requests.get(
            f"{self.base_url}/api/teamvteam",
            params={"team1": team1, "team2": team2},
            timeout=self.timeout_seconds,
        )
        response.raise_for_status()
        return response.json()
