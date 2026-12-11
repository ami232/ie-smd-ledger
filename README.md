# ledger

Reference version of `ledger`, the application built step by step in the labs of **Software Management & Development** (IE University, MFT & MCSDI). The labs and notes are at [ami232/ie-smd](https://github.com/ami232/ie-smd).

`ledger` keeps the transactions of your accounts in a database. From the command line or through a web API, it records transactions and gives the balance of each account, the spending by category and the net change of each month.

## Versions

Each tag is one state of the project, the solution of one lab:

| Tag | Contents |
|---|---|
| `s05-start`, `ledger-script` | the ledger as one file: Python 3.14 project with uv, `rich` for the table, Ruff as a development dependency, a VS Code debug configuration |
| `ledger-package` | a package with `models`, `storage`, `reports` and `cli`, a `months` command, Ruff rules in `pyproject.toml` |
| `ledger-database` | the transactions in a SQLite database through SQLAlchemy (`db.py`), with `import` and `add` commands; `models.py` and `reports.py` as in `ledger-package` |
| `ledger-api` | a REST API with FastAPI (`api.py`): accounts, transactions (list with filters, read, create, delete) and reports; `Transaction` has an `id` |
| `ledger-tests` | tests with pytest (`tests/`: the reports, storage on a database in memory, and the API with FastAPI's `TestClient`) and continuous integration with GitHub Actions (`.github/workflows/ci.yml`: Ruff and the tests on every pull request and on every push to `main`) |

The branch `main` goes further than the tags: it has the frontend, Docker, registry and cloud labs as they are handed out, with their TODOs not done. Until TODO 1 of the Docker lab (`CORS_ORIGINS` in `settings.py`) is written, the two CORS tests fail. The jobs `images` and `deploy` of the workflow need the secrets and variables of your own Azure deployment (see the cloud lab).

If you fall behind, copy the files of the tag you need into your own repository (on GitHub: switch to the tag, then **Code → Download ZIP**). Don't fork or clone this repository as your own: your repository must have your own history.

## Run it

```bash
uv run ledger import      # loads data/transactions.csv into ledger.db
uv run ledger balance
uv run ledger spending
uv run ledger months
uv run ledger add checking -12.50 restaurants "Lunch"
uv run fastapi dev src/ledger/api.py   # the API at http://127.0.0.1:8000, docs at /docs
uv run pytest             # the tests
```
