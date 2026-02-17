#!/usr/bin/env bash
set -euo pipefail

# DR drill: delete and restore a namespace from Velero backup.
# Usage: bash scripts/31-drill-namespace-restore.sh team-a
# Requirements: velero, kubectl, jq

NS=${1:-team-a}
CTX=${CTX:-k3d-work-eu}

kubectl config use-context "$CTX"

echo "[+] Ensure a recent backup exists..."
velero backup get

BACKUP_NAME=$(velero backup get -o json | jq -r '.items | sort_by(.status.completionTimestamp) | last | .metadata.name')
if [[ -z "${BACKUP_NAME}" || "${BACKUP_NAME}" == "null" ]]; then
  echo "No backup found. Create one: velero backup create on-demand --include-namespaces ${NS}"
  exit 1
fi

echo "[+] Deleting namespace ${NS}"
kubectl delete ns "${NS}" --ignore-not-found=true

echo "[+] Waiting for deletion..."
while kubectl get ns "${NS}" >/dev/null 2>&1; do
  sleep 2
done

echo "[+] Restoring namespace ${NS} from backup ${BACKUP_NAME}"
velero restore create "restore-${NS}-$(date +%s)" --from-backup "${BACKUP_NAME}" --include-namespaces "${NS}"

velero restore get

