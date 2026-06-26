# GitLab CI Pipeline Components Reference

This folder contains example GitLab CI pipelines for reference during migration.

## Files
- `.gitlab-ci.yml` - Complete GitLab CI pipeline with build, test, package, and deployment stages

## Key GitLab Patterns to Migrate
1. **Stages**: Map to Azure DevOps stages
2. **Jobs**: Map to jobs
3. **Image**: Determine runner equivalent
4. **Script**: Convert to script/bash task
5. **Artifacts**: Use Publish Build Artifacts
6. **Services**: Handle as environment setup
7. **Only/When**: Use conditions
8. **Manual gates**: Use approvals/environment checks

## Migration Mapping Example
| GitLab CI | Azure DevOps |
|-----------|-------------|
| `stage:` | `stage:` |
| `image:` | Docker task or runner setup |
| `script:` | `script:` task |
| `artifacts:` | `PublishBuildArtifacts` |
| `only:` | `trigger:` branch conditions |
| `when: manual` | Environment check/approval |
