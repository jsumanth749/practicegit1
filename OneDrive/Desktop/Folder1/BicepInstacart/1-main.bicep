targetScope = 'subscription'

param rgName string
param location string
param aspName string
param webAppName string

resource CreateRG 'Microsoft.Resources/resourceGroups@2025-04-01' = {
  name: rgName
  location: location
}

module appservice '2-resources.bicep' = {
  name: 'deploy-appservice'
  scope: resourceGroup(CreateRG.name)
  params: {
    location: location
    aspName: aspName
    webAppName: webAppName
  }
}

