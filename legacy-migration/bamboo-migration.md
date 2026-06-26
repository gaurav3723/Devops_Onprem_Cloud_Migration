# Bamboo to Azure DevOps Migration

## Bamboo Plan YAML → Azure DevOps YAML

### Key Mapping Points
- **Projects** → Azure DevOps Projects
- **Plans** → Pipelines
- **Stages** → Stages
- **Jobs** → Jobs within stages
- **Artifacts** → Publish Build Artifacts task
- **Deployment Projects** → Release Pipelines or environments

### Bamboo Specs Example
```yaml
version: 2
plan:
  key: DEMO-PLAN
  name: Demo Plan
  stages:
    - stage: Build
      jobs:
        - job: Build Job
          tasks:
            - script: mvn clean package
          artifacts:
            - name: JAR
              pattern: target/*.jar
```

### Azure DevOps Conversion
```yaml
trigger:
  - main

stages:
  - stage: Build
    jobs:
      - job: BuildJob
        steps:
          - script: mvn clean package
          - task: PublishBuildArtifacts@1
            inputs:
              pathToPublish: 'target'
              artifactName: 'JAR'
```

## Migration Risks
- Custom Bamboo plugins without ADO equivalents
- Shared credentials across multiple plans
- Complex deployment projects with manual approvals
- Plan branches with environment-specific logic
