| Jenkins Concept | Bamboo Concept | GitLab Concept | Azure DevOps Concept |
|---|---|---|---|
| Jenkinsfile | Plan YAML Specs | .gitlab-ci.yml | azure-pipelines.yml |
| Stage | Stage | Stage | Stage |
| Step | Task | Script | Step / Task |
| Agent | Agent | Runner | Agent / Pool |
| Credentials Plugin | Deployment Project Vars | CI/CD Variables | Variable Groups / Key Vault |
| Shared Libraries | Shared Libraries | Include / Templates | Template |
| Post Actions | Conditions | After Script | Post-job conditions |
| Environment Variables | Build Variables | Environment | Variables / Secrets |
| Artifact Plugin | Artifact | Artifacts / Cache | Publish Build Artifacts |
| Deployment Project | Release Project | Deployment | Release Pipeline / Environment |
| Approval Gate | Manual Stage | Manual Gate | Environment Checks |
| Webhook | Trigger | Pipeline Trigger | Build Validation |

## Migration Approach
1. **Discovery**: Map all Jenkins jobs, Bamboo plans, and GitLab CI pipelines
2. **Inventory**: Document build tools, agents, secrets, deployment targets
3. **Conversion**: Translate pipeline logic to Azure DevOps YAML
4. **Templates**: Create reusable templates for common patterns
5. **Testing**: Validate builds, tests, and deployments
6. **Cutover**: Run dual pipelines during transition
