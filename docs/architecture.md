# Architecture Overview

This document describes the target architecture for migrating the Spring PetClinic application from on-premises DevOps tooling to Azure DevOps and Azure cloud hosting.

## Components
- Azure Repos / GitHub for source control
- Azure DevOps pipeline for CI/CD orchestration
- Azure Container Registry for image storage
- Azure App Service for Containers / AKS / Azure Container Apps for runtime
- Key Vault for secrets management
- Log Analytics and Application Insights for observability
- Azure DevOps self-hosted agent pool for private network access

## Ingress and Egress
- HTTPS ingress through App Service or Application Gateway
- Outbound egress to database, external APIs, and artifact repositories
- Network restrictions using private endpoints and network policies
