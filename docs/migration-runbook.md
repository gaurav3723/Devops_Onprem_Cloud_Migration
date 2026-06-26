# Migration Runbook

## Purpose
This runbook provides step-by-step guidance for executing the DevOps toolchain migration.

## Pre-migration
- Inventory existing Jenkins, Bamboo, GitLab pipelines
- Capture application configuration and dependencies
- Validate container build and local deployment
- Confirm Azure subscription, service connections, and ACR provisioning

## Migration Steps
1. Import repository to Azure DevOps / GitHub
2. Set up Azure DevOps pipeline and variable groups
3. Provision ACR and runtime environment
4. Execute build, scan, and deploy to dev environment
5. Validate smoke tests and telemetry
6. Migrate Jira readiness data and align work tracking
