#!/usr/bin/env bash
set -euo pipefail

# Install observability stack on workload clusters (demo).
# Requirements: helm, kubectl

CLUSTERS=("k3d-work-eu" "k3d-work-us")

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

for CTX in "${CLUSTERS[@]}"; do
  echo "[+] Installing on $CTX"
  kubectl config use-context "$CTX"

  kubectl create ns monitoring --dry-run=client -o yaml | kubectl apply -f -

  helm upgrade --install kube-prom-stack prometheus-community/kube-prometheus-stack \
    -n monitoring \
    --set grafana.enabled=true

  kubectl create ns logging --dry-run=client -o yaml | kubectl apply -f -
  helm upgrade --install loki grafana/loki-stack \
    -n logging \
    --set promtail.enabled=true \
    --set grafana.enabled=false

  echo "[+] Done for $CTX"
done

echo "Grafana (per cluster):"
echo "  kubectl -n monitoring port-forward svc/kube-prom-stack-grafana 3000:80"

