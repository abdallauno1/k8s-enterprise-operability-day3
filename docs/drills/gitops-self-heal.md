# Drill: GitOps Self-Heal (Argo CD)

## Scenario
Manual drift in the cluster (someone changes a managed Deployment).

## Steps
1) Scale a managed Deployment to an unexpected replica count
2) Observe Argo CD OutOfSync
3) Verify automatic reconciliation back to Git desired state (selfHeal)
