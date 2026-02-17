# Runbook: Restore a Namespace (Velero)

## Steps (high level)
1) Confirm last successful backup
   - `velero backup get`
2) Restore the namespace
   - `velero restore create --from-backup <BACKUP_NAME> --include-namespaces <NS>`
3) Verify readiness
   - deployments ready, services endpoints
4) Validate app functionality
   - smoke test endpoint / internal curl
5) Record RTO/RPO and follow-ups
