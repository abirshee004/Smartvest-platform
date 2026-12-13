# Smartvest-platform

SmartVest is a portfolio project for exploring historical prices, expenses and returns across 9,999 mutual funds and 2,835 ETFs. The dashboard, filters, charts, comparisons and CSV exports share one FastAPI service.

## Explore the code

[Download the complete source archive](smartvest-source.tar.gz) and extract it with `tar -xzf smartvest-source.tar.gz` in an empty directory. The archive contains the React and TypeScript frontend, Python backend, historical datasets, model scores and the scripts used to prepare them.

The root Dockerfile extracts this archive automatically. The Render Blueprint runs a single free web service. See [deployment notes](DEPLOY.md) for details.

## Local preview

Run these commands from the cloned repository with Docker running.

```sh
docker build -t smartvest .
docker run --rm -p 127.0.0.1:10000:10000 smartvest
```

Visit [the dashboard](http://127.0.0.1:10000/dashboard) or [the API documentation](http://127.0.0.1:10000/docs).

## How rankings work

The original Random Forest and Decision Tree models run offline. The app filters the snapshot and ranks matching records by their saved model scores. Startup verifies that the scores match the CSVs. The model binaries are excluded from this repository.

Historical data and model estimates are provided for education. They do not guarantee future returns.

Created by [Abir Shee](https://github.com/abirshee004).
