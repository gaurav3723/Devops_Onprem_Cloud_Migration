param location string = 'eastus'
param environment string = 'dev'

module infraModule 'main.bicep' = {
  name: 'infraDeployment'
  params: {
    location: location
    environment: environment
  }
}

output acrLoginServer string = infraModule.outputs.acrLoginServer
output appServiceHostName string = infraModule.outputs.appServiceHostName
output keyVaultUri string = infraModule.outputs.keyVaultUri
