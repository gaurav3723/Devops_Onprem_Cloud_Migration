# GitLab CI to Azure DevOps Migration

## .gitlab-ci.yml → azure-pipelines.yml

### Key Concepts
- **Stages** → Stages
- **Jobs** → Jobs
- **Runners** → Agent pools
- **Variables** → Variable groups
- **Artifacts** → Publish artifacts
- **Environments** → Environments
- **Rules** → Conditions

### GitLab CI Example
```yaml
stages:
  - build
  - test
  - deploy

variables:
  MAVEN_OPTS: -Xmx512m

build:
  stage: build
  script:
    - mvn clean package -DskipTests
  artifacts:
    paths:
      - target/*.jar

deploy:
  stage: deploy
  script:
    - docker build -t myapp:latest .
  only:
    - main
```

### Azure DevOps Conversion
```yaml
trigger:
  - main

variables:
  MAVEN_OPTS: -Xmx512m

stages:
  - stage: Build
    jobs:
      - job: Build
        steps:
          - script: mvn clean package -DskipTests
          - task: PublishBuildArtifacts@1

  - stage: Deploy
    condition: eq(variables['Build.SourceBranch'], 'refs/heads/main')
    jobs:
      - job: Deploy
        steps:
          - script: docker build -t myapp:latest .
```

## Migration Considerations
- Gitlab runners → self-hosted or hosted agents
- Protected branches → branch policies in ADO
- Container registry references → Azure Container Registry
- Deployment tokens → service connections
- Multiple environments → ADO environments with approvals
