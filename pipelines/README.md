# Pipeline Files and Migration Reference

This folder contains pipeline configurations, inventory artifacts, and migration mappings.

## Azure DevOps Pipelines

### Application CI/CD Pipeline
- **`../../azure-pipelines.yml`** - Main pipeline for application build, test, scan, and deployment
  - Triggers on main and feature/* branches
  - Stages: Build → Scan → Deploy Dev → Smoke Test
  - Uses reusable templates from `/templates`

### Infrastructure Deployment Pipeline
- **`../../azure-pipelines-infra.yml`** - Dedicated pipeline for infrastructure as code deployment
  - Triggers on changes to `bicep/*` or `terraform/*` folders
  - Stages: Validate Bicep → Plan Terraform → Apply Terraform → Deploy Bicep → Validate
  - Supports both Bicep and Terraform infrastructure definitions
  - Includes automated infrastructure testing and validation

## Pipeline Inventory and Migration Mappings

- `pipeline_inventory.csv` - Inventory of discovered pipelines
- `pipeline_inventory.json` - Machine-readable inventory
- `migration_mapping_matrix.md` - Jenkins, Bamboo, GitLab to Azure DevOps mapping table
- `jenkins-migration.md` - Jenkins-specific migration patterns
- `bamboo-migration.md` - Bamboo-specific migration patterns
- `gitlab-migration.md` - GitLab CI-specific migration patterns
