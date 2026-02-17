# Observability Stack

## Components
- kube-prometheus-stack (Prometheus, Alertmanager, Grafana)
- Loki + Promtail (logs)

## Minimal alert example
See: `platform/observability/alerts-high-pod-restarts.yaml`

## Production notes
- Pin chart versions
- Enable persistence
- Integrate with SSO and external alert receivers
