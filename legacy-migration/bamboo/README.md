# Bamboo Pipeline Components Reference

This folder contains example Bamboo pipeline specs for reference during migration.

## Files
- `bamboo-specs.yml` - Complete Bamboo deployment project configuration with stages and tasks

## Key Bamboo Patterns to Migrate
1. **Plans**: Map to pipelines
2. **Stages**: Convert to stages
3. **Jobs**: Convert to jobs
4. **Tasks**: Map to steps/tasks
5. **Artifacts**: Use Publish Build Artifacts
6. **Deployment Projects**: Use Release pipelines or environments
7. **Variables**: Move to variable groups
8. **Manual stages**: Use environment checks/approvals

## Migration Mapping Example
| Bamboo | Azure DevOps |
|--------|-------------|
| `stage:` | `stage:` |
| `script:` | `script:` task |
| `artifact:` | `PublishBuildArtifacts` |
| `deployment:` | `environment:` with deployment |
| `manual-stage: true` | `condition:` with checks |
