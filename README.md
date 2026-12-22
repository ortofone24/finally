# FinAlly

FinAlly is an AI-powered trading workstation that combines live market data, simulated trading, portfolio analytics, and an AI copilot. The project follows a FastAPI backend and static Next.js frontend architecture, with SQLite persistence and Server-Sent Events.

The repository currently contains the backend market-data subsystem. The full workstation described in [the project plan](planning/PLAN.md) is still under development.

## Features available

- Geometric Brownian Motion price simulator with correlated moves and market events
- Optional Massive/Polygon.io market-data polling
- Thread-safe shared price cache
- SSE price streaming
- Live terminal demo for the ten default watchlist tickers
- Backend unit and integration tests

## Requirements

- Python 3.12+
- [uv](https://docs.astral.sh/uv/)

## Quick start

```powershell
cd backend
uv sync --extra dev
uv run market_data_demo.py
```

The demo streams simulated prices for 60 seconds or until stopped with `Ctrl+C`.

To use Massive/Polygon.io instead of the simulator, set `MASSIVE_API_KEY` in the project environment:

```powershell
$env:MASSIVE_API_KEY="your-api-key"
```

## Tests

Run the backend test suite and lint checks:

```powershell
cd backend
uv run --extra dev pytest
uv run --extra dev ruff check app tests
```

Additional backend usage details are in [backend/README.md](backend/README.md).

## Project documentation

- [Project plan](planning/PLAN.md) - vision, architecture, API contract, and implementation roadmap
- [Market-data summary](planning/MARKET_DATA_SUMMARY.md) - completed market-data component
- [License](LICENSE)
