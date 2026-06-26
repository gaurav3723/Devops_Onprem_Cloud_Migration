# Jenkins Pipeline Components Reference

This folder contains example Jenkins pipelines for reference during migration.

## Files
- `Jenkinsfile-petclinic` - Complete declarative pipeline for Spring PetClinic build, test, and deployment

## Key Jenkins Patterns to Migrate
1. **Agents**: Map to Azure DevOps agent pools
2. **Stages**: Convert to ADO stages
3. **Environment variables**: Move to variable groups or Key Vault
4. **Credentials**: Migrate to Azure Key Vault
5. **Artifacts**: Use Publish Build Artifacts task
6. **Post actions**: Use post-job conditions
7. **Email notifications**: Use Azure Pipelines notifications
8. **Manual approvals**: Use environment checks

## Migration Mapping Example
| Jenkins | Azure DevOps |
|---------|-------------|
| `agent any` | `vmImage: 'ubuntu-latest'` |
| `withCredentials([...])` | `variable groups` + Key Vault |
| `mail to:` | Pipeline notification settings |
| `input` | Environment checks/approvals |
| `archiveArtifacts` | PublishBuildArtifacts task |
