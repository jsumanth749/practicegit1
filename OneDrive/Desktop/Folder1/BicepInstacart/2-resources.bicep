targetScope = 'resourceGroup'
param location string
param aspName string
param webAppName string

resource appServicePlan 'Microsoft.Web/serverfarms@2023-01-01' = {
  name: aspName
  location: location
  sku: {
    capacity: 1
  }
    name: 'p1v2'
    tier: 'Basic'
  }
  
  resource webApp 'Microsoft.Web/sites@2023-01-01' = {
    name: webAppName
    location: location
    kind: 'app'
    properties: {
      serverFarmId: appServicePlan.id
      siteConfig: {
        netFrameworkVersion:'v10'
       }
    }
  }
    