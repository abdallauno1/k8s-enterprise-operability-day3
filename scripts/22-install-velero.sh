#!/usr/bin/env bash
set -euo pipefail

# Install Velero on workload clusters using MinIO as backend (demo)
# Requirements: velero CLI, kubectl

CLUSTERS=("k3d-work-eu" "k3d-work-us")
BUCKET=${BUCKET:-velero}
ACCESS_KEY=${ACCESS_KEY:-minioadmin}
SECRET_KEY=${SECRET_KEY:-minioadmin}
REGION=${REGION:-minio}

for CTX in "${CLUSTERS[@]}"; do
  echo "[+] Installing Velero on $CTX"
  kubectl config use-context "$CTX"

  MINIO_SVC="http://minio.minio.svc:9000"

  cat > /tmp/credentials-velero <<EOF
[default]
aws_access_key_id=${ACCESS_KEY}
aws_secret_access_key=${SECRET_KEY}
EOF

  velero install \
    --provider aws \
    --plugins velero/velero-plugin-for-aws:v1.10.0 \
    --bucket "${BUCKET}" \
    --secret-file /tmp/credentials-velero \
    --backup-location-config region=${REGION},s3ForcePathStyle="true",s3Url=${MINIO_SVC} \
    --snapshot-location-config region=${REGION} \
    --use-volume-snapshots=false

  velero schedule create hourly --schedule "0 * * * *" --ttl 168h0m0s
done

