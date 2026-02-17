# Day3 – Observability + Disaster Recovery Drills (Kubernetes Specialist)

This phase completes the blueprint with **operability** and **resilience**:
- Observability baseline (metrics + logs) with Grafana
- Alerting example (one minimal rule)
- Backup & Disaster Recovery using Velero
- A documented restore drill (RTO/RPO recording)
- Failure scenarios (GitOps self-heal + basic checklist)

> The goal is not installing tools; it’s proving you can **operate** Kubernetes under failure.

---

## Deliverables

### Observability
- kube-prometheus-stack (Prometheus + Alertmanager + Grafana)
- Loki (logs) + Promtail
- Example alert rule + drill procedure

### Backup & DR
- Velero install template (MinIO local backend for demo)
- Restore drill runbook + validation checklist

### Failure drills
- GitOps self-heal drill (manual drift → auto-reconcile)
- Node/pod failure checklist (safe)

---

## Quick start (local demo)

### Prereqs
- kubectl, helm
- clusters already created (Day1)
- governance already applied (Day2)

### 1) Install Observability (on workload clusters)
```bash
bash scripts/11-install-observability.sh
```

### 2) Install MinIO + Velero (on workload clusters)
```bash
bash scripts/21-install-minio.sh
bash scripts/22-install-velero.sh
```

### 3) Run DR drill
```bash
bash scripts/31-drill-namespace-restore.sh team-a
```

Record results in: `docs/drills/dr-namespace-restore.md`

---

## Outcomes
- Grafana dashboards show cluster + app metrics
- Logs visible in Grafana via Loki
- You can restore a deleted namespace/app from Velero backups
- You can demonstrate GitOps drift reconciliation

Abdalla Mady • DevOps Engineering
