# litellm dashboard and ops

Purpose: operator notes for running LiteLLM as a self-hosted gateway, with current upstream references.

Source note: this file was checked against official LiteLLM docs on 2026-03-09, especially the getting started, Docker quick start, and virtual keys docs:
- https://docs.litellm.ai/docs/proxy/docker_quick_start
- https://docs.litellm.ai/docs/proxy/virtual_keys

## What LiteLLM gives you operationally

- One OpenAI-compatible gateway in front of multiple model providers.
- A central place to keep provider keys off application hosts.
- Optional DB-backed admin features such as virtual keys, users, teams, spend tracking, and model access policy.
- A UI/admin surface that becomes much more useful once database-backed features are enabled.

## Core config categories worth knowing

- `model_list`: friendly aliases and the provider-specific backing models/apps.
- `general_settings`: proxy-wide behavior such as the master key and whether models live in DB.
- `litellm_settings`: SDK-level behavior exposed through config, such as TLS verification and callbacks.
- `router_settings`: request timeout and retry behavior for upstream routing.

## Minimal deployment pattern

```bash
# 1. Create a .env with the secrets LiteLLM and Postgres need.
cat > .env <<'EOF'
DATABASE_URL=postgresql://litellm:change-me@postgres:5432/litellm
POSTGRES_PASSWORD=change-me
LITELLM_MASTER_KEY=change-me-too
OPENAI_API_KEY=...
ANTHROPIC_API_KEY=...
EOF

# 2. Copy the provided templates into place.
cp docker-compose.template.yml compose.yaml
cp config.template.yaml config.yaml

# 3. Start the stack in the background.
docker compose up -d
```

Usage notes: in production, front the proxy with nginx and keep the LiteLLM port bound to `127.0.0.1`.

## UI/dashboard expectations

- The dashboard/admin experience is tied to the proxy and is most useful when a database is configured.
- Virtual keys are the practical gateway feature to turn on first because they let you hand out proxy-scoped credentials instead of raw provider keys.
- The official docs route virtual key management through the proxy admin APIs such as `/key/generate`, plus user/team management endpoints.
- Budgeting, rate limits, teams, and users build on the same DB-backed control plane.

## SSH tunnel pattern for private admin access

```bash
# Keep LiteLLM bound locally on the server.
docker compose ps

# Forward the LiteLLM UI/proxy port to your workstation.
ssh -N -L 4000:127.0.0.1:4000 ubuntu@100.83.254.6

# Browse the local tunnel endpoint on your workstation.
curl -I http://127.0.0.1:4000
```

Usage notes: this is the safest routine access pattern for a personal infra stack.

## High-value settings to think about early

- `LITELLM_MASTER_KEY`: treat it like an admin credential, not an app token.
- `DATABASE_URL`: required if you want spend tracking, users, teams, or virtual keys.
- `store_model_in_db`: leave off until you explicitly want DB-managed model config.
- `ssl_verify`: keep true outside controlled lab scenarios.
- `num_retries` and `timeout`: tune for your apps, because silent long waits feel like outages.

## Recommended first operational path

1. Stand up the proxy locally behind nginx or an SSH tunnel.
2. Verify model aliases with direct curl or your app client.
3. Add Postgres and master key management.
4. Move app access to LiteLLM virtual keys instead of raw provider credentials.
5. Layer in budgets, teams, and logging callbacks after the base path is stable.

## Example quick checks

```bash
# Check container health and logs after boot.
docker compose ps
docker compose logs --tail 200 litellm

# Verify the proxy is answering locally on the host.
curl -s http://127.0.0.1:4000/health/liveliness

# Inspect whether the database container is healthy enough for admin features.
docker compose logs --tail 100 postgres
```

Usage notes: if admin features fail to start, suspect the database connection before suspecting the model providers.
