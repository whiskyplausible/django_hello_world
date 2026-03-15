# Django Hello World (PostgreSQL + Docker)

Minimal Django app that talks to PostgreSQL and runs in a container. All secrets and DB config come from **environment variables**, so it works locally, in Docker, and on platforms like Bunny (magic containers) that inject env at runtime.

## Environment variables

Set these when running the container (Docker `-e`, `--env-file`, or your platform’s env config):

| Variable | Required | Description |
|----------|----------|-------------|
| `DJANGO_SECRET_KEY` or `SECRET_KEY` | Yes (in prod) | Django secret key. Use a long random string in production. |
| `DATABASE_URL` | Yes | PostgreSQL URL, e.g. `postgres://user:password@host:5432/dbname` or `postgresql://...` |

Optional:

- **`DJANGO_ALLOWED_HOSTS`** – Comma-separated hosts (default: `localhost,127.0.0.1`). Add your Bunny/public host here.
- **`DJANGO_DEBUG`** – Set to `1`, `true`, or `yes` to enable debug (avoid in production).

These are plain env vars, so any container runtime (Docker, Kubernetes, Bunny magic containers, etc.) can provide them the same way.

## Run with Docker

**Build:**

```bash
docker build -t django-hello .
```

**Run using a `.env` file** (Docker loads it into the container’s environment):

```bash
cp .env.example .env
# Edit .env with your values (DJANGO_SECRET_KEY, DATABASE_URL), then:
docker run -p 8000:8000 --env-file .env django-hello
```

Or pass variables inline:

```bash
docker run -p 8000:8000 \
  -e DJANGO_SECRET_KEY=your-secret-key \
  -e DATABASE_URL=postgres://user:password@host.docker.internal:5432/mydb \
  django-hello
```

On Linux, use the host’s real IP or a network that can reach the DB instead of `host.docker.internal` if needed.

Open **http://localhost:8000/** — you should see JSON with “Hello, World!” and DB connection info.

## Run locally (no Docker)

```bash
python -m venv .venv
.venv\Scripts\activate   # Windows
# source .venv/bin/activate   # macOS/Linux
pip install -r requirements.txt
cp .env.example .env
# Edit .env, then:
set -a && . .env && set +a   # or export vars manually
python manage.py runserver
```

## Bunny / other container platforms

Configure the same variables in your platform’s UI or config (e.g. “Environment variables” or “Secrets”). The app reads `os.environ` at startup, so as long as the platform injects `DJANGO_SECRET_KEY` (or `SECRET_KEY`) and `DATABASE_URL` into the container env, it will work the same as in Docker.
