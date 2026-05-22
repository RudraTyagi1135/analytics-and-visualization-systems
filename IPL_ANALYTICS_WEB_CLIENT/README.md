# IPL Analytics Web Client

A Flask web client for the companion `IPL_API_FLASK` REST API. The app loads IPL teams from the API, lets a user select two teams, and renders their head-to-head record.

## Architecture

```text
Browser
  -> Flask routes and Jinja template
  -> IPLApiClient
  -> IPL Analytics REST API
```

The client is intentionally separate from the analytics API. Runtime values such as host, port, API base URL, and request timeout are stored in `config.yaml`.

## Project Structure

```text
IPL_ANALYTICS_WEB_CLIENT/
|-- app.py
|-- config.yaml
|-- requirements.txt
|-- templates/
|   `-- index.html
`-- src/
    `-- ipl_client/
        |-- __init__.py
        |-- api.py
        |-- config.py
        `-- views.py
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## Configuration

Edit `config.yaml` if the backend API is running somewhere else.

```yaml
app:
  host: 127.0.0.1
  port: 7000
  debug: true

api:
  base_url: http://127.0.0.1:5000
  timeout_seconds: 5
```

## Run

Start the companion API in `../IPL_API_FLASK` first, then run:

```bash
python app.py
```

Open:

```text
http://127.0.0.1:7000
```

## API Endpoints Used

- `GET /api/teams`
- `GET /api/teamvteam?team1=<team>&team2=<team>`

## Notes

- The app uses `requests` query parameters instead of string-building URLs, so team names with spaces are handled correctly.
- The dropdowns stay populated after validation or API errors.
- The client validates that two different teams are selected before calling the API.
