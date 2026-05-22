from src.dashboard_app import create_app


app = create_app()


if __name__ == "__main__":
    app.run(debug=app.config["APP_DEBUG"])
