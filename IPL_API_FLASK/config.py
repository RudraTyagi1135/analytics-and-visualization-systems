from dataclasses import dataclass
from pathlib import Path

import yaml


PROJECT_ROOT = Path(__file__).resolve().parent
CONFIG_PATH = PROJECT_ROOT / "config.yaml"


@dataclass(frozen=True)
class APIConfig:
    host: str
    port: int
    debug: bool
    matches_url: str
    balls_url: str


def load_config(path: Path = CONFIG_PATH) -> APIConfig:
    with path.open("r", encoding="utf-8") as config_file:
        raw = yaml.safe_load(config_file) or {}

    app_config = raw.get("app", {})
    data_config = raw.get("data", {})

    return APIConfig(
        host=app_config.get("host", "127.0.0.1"),
        port=int(app_config.get("port", 5000)),
        debug=bool(app_config.get("debug", False)),
        matches_url=data_config["matches_url"],
        balls_url=data_config["balls_url"],
    )
