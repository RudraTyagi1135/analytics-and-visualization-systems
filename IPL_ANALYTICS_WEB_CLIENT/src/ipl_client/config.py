from dataclasses import dataclass
from pathlib import Path

import yaml


PROJECT_ROOT = Path(__file__).resolve().parents[2]
CONFIG_PATH = PROJECT_ROOT / "config.yaml"


@dataclass(frozen=True)
class ClientConfig:
    host: str
    port: int
    debug: bool
    api_base_url: str
    timeout_seconds: int


def load_config(path: Path = CONFIG_PATH) -> ClientConfig:
    with path.open("r", encoding="utf-8") as config_file:
        raw = yaml.safe_load(config_file) or {}

    app_config = raw.get("app", {})
    api_config = raw.get("api", {})

    return ClientConfig(
        host=app_config.get("host", "127.0.0.1"),
        port=int(app_config.get("port", 7000)),
        debug=bool(app_config.get("debug", False)),
        api_base_url=api_config.get("base_url", "http://127.0.0.1:5000"),
        timeout_seconds=int(api_config.get("timeout_seconds", 5)),
    )
