# IPL Analytics REST API

A Flask API that serves IPL team, batting, and bowling analytics from match and ball-by-ball datasets.

## Architecture

```text
HTTP request
  -> Flask routes
  -> team_stats.py / player_stats.py
  -> data_loader.py
  -> configured CSV data sources
```

Runtime settings and dataset URLs live in `config.yaml`.

## Project Structure

```text
IPL_API_FLASK/
|-- app.py
|-- config.py
|-- config.yaml
|-- data_loader.py
|-- team_stats.py
|-- player_stats.py
|-- requirements.txt
|-- LICENSE
`-- README.md
```

## Setup

```bash
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

## Configuration

Edit `config.yaml` to change server settings or dataset sources.

```yaml
app:
  host: 127.0.0.1
  port: 5000
  debug: true
```

## Run

```bash
python app.py
```

Open:

```text
http://127.0.0.1:5000
```

## Endpoints

| Endpoint | Query Parameters | Purpose |
| --- | --- | --- |
| `/api/teams` | none | List all teams |
| `/api/teamvteam` | `team1`, `team2` | Head-to-head team record |
| `/api/team-record` | `team` | Overall and opponent-wise team record |
| `/api/batting-record` | `batsman` | Batter analytics |
| `/api/bowling-record` | `bowler` | Bowler analytics |

## Examples

```text
GET /api/teams
GET /api/teamvteam?team1=Mumbai Indians&team2=Chennai Super Kings
GET /api/batting-record?batsman=Virat Kohli
GET /api/bowling-record?bowler=Jasprit Bumrah
```

## Notes

- Dataset URLs are configured instead of hardcoded in `data_loader.py`.
- Analytics responses convert NumPy scalar values into JSON-compatible values.
- Missing batting or bowling averages are returned as `null` instead of non-standard `Infinity` or `NaN`.
