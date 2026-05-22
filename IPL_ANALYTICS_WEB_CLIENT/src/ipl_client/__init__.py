from flask import Flask

from .api import IPLApiClient
from .config import load_config
from .views import create_blueprint


def create_app() -> Flask:
    config = load_config()
    app = Flask(__name__, template_folder="../../templates")
    app.config.update(
        APP_HOST=config.host,
        APP_PORT=config.port,
        APP_DEBUG=config.debug,
    )

    api_client = IPLApiClient(config.api_base_url, config.timeout_seconds)
    app.register_blueprint(create_blueprint(api_client))
    return app
