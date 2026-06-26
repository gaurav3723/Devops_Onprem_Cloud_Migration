param location string = resourceGroup().location
param containerAppsEnvName string = 'cae-${uniqueString(resourceGroup().id)}'
param logAnalyticsWorkspaceId string

resource containerAppsEnv 'Microsoft.App/managedEnvironments@2023-05-01' = {
  name: containerAppsEnvName
  location: location
  properties: {
    appLogsConfiguration: {
      destination: 'log-analytics'
      logAnalyticsConfiguration: {
        customerId: logAnalyticsWorkspaceId
      }
    }
  }
}

output containerAppsEnvId string = containerAppsEnv.id
