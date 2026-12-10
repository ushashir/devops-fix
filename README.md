# devops-practice

A Flask app behind nginx, using Redis (hit counter) and Postgres.

## Run!

```bash
docker compose up -d --build
./verify.sh
```

`verify.sh` runs three checks through nginx:
- `http://localhost:8080/health` returns `{"status":"ok"}`
- `http://localhost:8080/` returns a hit counter that increases
- `http://localhost:8080/db` returns the Postgres version

All three must pass before the app can be deployed.
