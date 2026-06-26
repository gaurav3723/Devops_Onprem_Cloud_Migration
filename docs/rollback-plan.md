# Rollback Plan

## Goal
Provide a clear rollback path in case deployment or cloud migration issues occur.

## Rollback Options
- Redeploy previous container image tag from ACR
- Swap App Service slots back to the prior production slot
- AKS rollout undo using `kubectl rollout undo`
- Container Apps revision rollback to last healthy revision

## Validation
- Confirm application health endpoint
- Validate end-to-end connectivity
- Verify telemetry and logs after rollback
