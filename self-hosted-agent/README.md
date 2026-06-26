# Self-Hosted Agent Pool

This folder contains documentation for the Azure DevOps self-hosted agent pool.

## Recommendation
- Create an agent pool named `ado-selfhosted-linux`
- Install the Azure DevOps agent on a Linux VM or container
- Include tooling: Java, Maven, Docker, Azure CLI, kubectl, Helm, Trivy

## Evidence
- Capture a completed pipeline run on the self-hosted pool
- Document network access, proxy settings, and private endpoint access
