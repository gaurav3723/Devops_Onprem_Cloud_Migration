# Jenkins to Azure DevOps Migration

## Jenkinsfile Pattern → Azure DevOps YAML

### Jenkins Pipeline Example
```groovy
pipeline {
  agent any
  stages {
    stage('Build') {
      steps {
        sh 'mvn clean package -DskipTests'
      }
    }
    stage('Test') {
      steps {
        sh 'mvn test'
      }
    }
    stage('Deploy') {
      steps {
        sh 'docker build -t myapp:latest .'
      }
    }
  }
}
```

### Azure DevOps Equivalent
```yaml
trigger:
  - main

stages:
  - stage: Build
    jobs:
      - job: BuildJob
        pool:
          vmImage: 'ubuntu-latest'
        steps:
          - script: mvn clean package -DskipTests
  - stage: Test
    jobs:
      - job: TestJob
        pool:
          vmImage: 'ubuntu-latest'
        steps:
          - script: mvn test
  - stage: Deploy
    jobs:
      - job: DeployJob
        pool:
          vmImage: 'ubuntu-latest'
        steps:
          - script: docker build -t myapp:latest .
```

## Migration Checklist
- [ ] Map Jenkins agents to Azure DevOps agent pools
- [ ] Convert credentials to Azure Key Vault
- [ ] Replace Jenkins plugins with Azure DevOps tasks
- [ ] Convert shared libraries to reusable templates
- [ ] Validate build artifact compatibility
- [ ] Update webhooks to Azure DevOps
- [ ] Test end-to-end pipeline execution
