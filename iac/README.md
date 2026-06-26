# Infrastructure as Code

This folder contains production-grade infrastructure templates using Bicep and Terraform.

## Bicep Templates
- `main.bicep` - main infrastructure (ACR, App Service, Key Vault, Log Analytics, App Insights)
- `deployment.bicep` - orchestration template
- `aks.bicep` - Azure Kubernetes Service template
- `container-apps-env.bicep` - Container Apps environment
- `parameters.json` - bicep parameter values

### Deploy with Bicep
```bash
az bicep build --file bicep/main.bicep
az deployment group create \
  --name petclinic-deployment \
  --resource-group my-rg \
  --template-file bicep/main.bicep \
  --parameters bicep/parameters.json
```

## Terraform Templates
- `main.tf` - infrastructure resources
- `variables.tf` - input variables
- `outputs.tf` - output values
- `backend.tf` - state management
- `terraform.tfvars` - variable values

### Deploy with Terraform
```bash
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

## Resources Deployed
- Azure Container Registry (ACR)
- Azure App Service Plan and App Service for Containers
- Azure Key Vault
- Log Analytics Workspace
- Application Insights
- Optional: AKS cluster, Container Apps environment

## Variables
- `environment`: dev, staging, or prod
- `location`: Azure region (default: eastus)
