# Monitoring for matrix-bridge-messager

This directory contains the monitoring stack configuration used by `docker-compose.yml`.

## Files

- `prometheus.yml`: scrape config and alertmanager target.
- `alert.rules.yml`: alert rules for bridge availability, errors, and queue depth.
- `alertmanager.yml`: alert routing configuration.

## Run

```bash
docker compose --profile monitoring up -d
```

## Endpoints

- Prometheus: `http://localhost:9090`
- Grafana: `http://localhost:3000`
- Alertmanager: `http://localhost:9093`

Before production use, replace the default webhook URL in `alertmanager.yml`.
