# Failure Scenarios Checklist (Safe)

- Delete a pod → verify it is recreated and becomes Ready
- Drain a node (if multi-node) → verify rescheduling
- Break an allow NetworkPolicy (in dev) → validate failure and rollback
- Attempt privileged pod / :latest → ensure admission denies
