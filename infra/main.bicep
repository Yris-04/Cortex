targetScope = 'subscription'

  param location string = 'westeurope'
  param projectName string = 'cortex'
  param environment string = 'dev'

  var resourceGroupName = '${projectName}-${environment}-rg'

  resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
    name: resourceGroupName
    location: location
  }

  output resourceGroupName string = rg.name
