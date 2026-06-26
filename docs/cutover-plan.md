# Cutover Plan

## Objective
Perform a controlled cutover from the legacy on-prem DevOps pipeline to the new Azure DevOps/Azure deployment path.

## Cutover Tasks
- Freeze changes on the legacy pipeline branch
- Verify latest container image build and deployment artifacts
- Execute final production validation tests
- Update DNS or application routing if needed
- Transition approvals and release governance to Azure DevOps

## Rollback Criteria
- Deployment failures
- Critical service availability issues
- Data or configuration mismatch
