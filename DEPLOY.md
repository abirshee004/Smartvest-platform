# SmartVest on Render

This repository is public. The deployed website and its API, including CSV exports, are public. Only publish data you have permission to share.

1. Keep the Dockerfile, render.yaml and smartvest-source.tar.gz together at the repository root.
2. In [Render](https://dashboard.render.com/) select **New → Blueprint** and connect just that repository. Use the root `render.yaml`.
3. Confirm that the preview lists exactly one **Free** web service and no paid resources. Deploy it.
4. Open the assigned URL and check `/health`, then refresh `/analytics` and request recommendations from both explorers. A sleeping free service can take a minute to wake.

The root Dockerfile builds React and runs FastAPI with one worker. Keep the default relative API path. No API keys, database or persistent disk are needed.

## Updating the historical snapshot

The hosted app filters and ranks precomputed predictions. The original model files stay local. After changing data, preprocessing or models, install the original backend requirements, put both trusted models in `backend/models`, and run `python prepare_scores.py` from `backend`. Repackage the updated source directory with both CSVs and corresponding scores in smartvest-source.tar.gz. Keep the backend and frontend directories at the archive root. Exclude models, environments and credentials. Startup rejects a stale CSV checksum.

## Local container check

From the project root, run `docker build -t smartvest-portfolio .` then `docker run --rm --memory=512m -p 127.0.0.1:10000:10000 smartvest-portfolio`. Open [SmartVest](http://127.0.0.1:10000/).

