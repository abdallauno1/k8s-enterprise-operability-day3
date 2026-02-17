#!/usr/bin/env bash
set -euo pipefail

# Install MinIO on workload clusters for demo Velero backend
# Requirements: helm, kubectl

CLUSTERS=("k3d-work-eu" "k3d-work-us")

helm repo add minio https://charts.min.io/
helm repo update

for CTX in "${CLUSTERS[@]}"; do
  echo "[+] Installing MinIO on $CTX"
  kubectl config use-context "$CTX"
  kubectl create ns minio --dry-run=client -o yaml | kubectl apply -f -

  helm upgrade --install minio minio/minio \
    -n minio \
    --set accessKey=minioadmin \
    --set secretKey=minioadmin \
    --set resources.requests.memory=256Mi

  echo "[+] Done for $CTX"
done

