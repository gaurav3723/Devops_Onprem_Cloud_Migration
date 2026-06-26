# DevOps On-Prem to Cloud Migration Assessment

This repository provides a complete scaffold for a DevOps toolchain migration assessment from on-prem Jenkins/Bamboo/GitLab and Jira Server/Data Center to Azure DevOps, Azure cloud runtime, GitHub Actions, and Jira Cloud.

## Repo Structure
- `apps/` - sample workload source code folders
- `container/` - Docker packaging and local ingress simulation files
- `pipelines/` - migration inventory, mapping, and legacy pipeline guidance
- `templates/` - reusable Azure DevOps YAML templates
- `github-actions/` - alternate GitHub Actions workflow
- `legacy-migration/` - Jenkins, Bamboo, and GitLab migration reference
- `self-hosted-agent/` - self-hosted agent setup documentation
- `iac/` - infrastructure as code artifacts and guidance
- `k8s/` - Kubernetes deployment/service/ingress/network policy manifests
- `tools/` - analysis scripts for pipeline and Jira readiness inventories
- `reports/` - generated inventory and readiness report placeholders
- `docs/` - architecture, runbook, cutover, rollback, and hypercare documents

## Getting Started
1. Clone or fork this repository.
2. Add the Spring PetClinic source under `apps/spring-petclinic`.
3. Populate the Azure DevOps variables and service connection in `azure-pipelines.yml`.
4. Validate local container build with `docker-compose -f docker-compose.local.yml up --build`.
5. Use `tools/pipeline_inventory_analyzer.py` and `tools/jira_migration_readiness_analyzer.py` to generate inventory artifacts.
6. Review `docs/` and `reports/` for migration delivery artifacts.

## Notes
- This scaffold is designed to cover all assessment modules, including containerization, pipeline migration, self-hosted agents, Jira readiness, IaC, ingress/egress, and rollback planning.
- Replace placeholder values in YAML, scripts, and docs before running in a real Azure environment.

