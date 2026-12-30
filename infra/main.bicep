targetScope = 'resourceGroup'

// PARAMETERS
@description('Azure deployment region')
param location string

@description('Deployment environment')
@allowed(['dev', 'test', 'prod'])
param environment string

@description('Base name of the Foundry account')
param foundryBaseName string
//param foundryBaseName string = 'aif-aiengineering'

@description('Base name of the Foundry project')
param projectBaseName string

@description('Instance identifier')
param instance string

@description('Allow access to public endpoint for this lab')
@allowed(['Enabled', 'Disabled'])
param publicNetworkAccess string

@description('Additional tags')
param extraTags object = {}

@description('Model deployment name')
param modelDeploymentName string

@description('Model name')
param modelName string

@description('Model format')
param modelFormat string

@description('Model version')
param modelVersion string

@description('Model deployment SKU')
param modelSkuName string

@description('Model deployment capacity')
@minValue(1)
param modelCapacity int

// VARIABLES
var foundryName = '${foundryBaseName}-${environment}-${instance}'
var projectName = '${projectBaseName}-${environment}'
var commonTags = union({
  environment: environment
  project: 'AI-Engineering'
  managedBy: 'Bicep'
}, extraTags)

resource foundry 'Microsoft.CognitiveServices/accounts@2025-06-01' = {
  name: foundryName
  location: location
  kind: 'AIServices'
  sku: {
    name: 'S0'
  }
  identity: {
    type: 'SystemAssigned'
  }
  tags: commonTags
  properties: {
    allowProjectManagement: true
    customSubDomainName: foundryName
    disableLocalAuth: true
    publicNetworkAccess: publicNetworkAccess
  }
}

resource project 'Microsoft.CognitiveServices/accounts/projects@2025-06-01' = {
  parent: foundry
  name: projectName
  location: location
  identity: {
    type: 'SystemAssigned'
  }
  tags: commonTags
  properties: {
    displayName: projectName
    description: 'AI Engineering ${environment} project'
  }
}
resource modelDeployment 'Microsoft.CognitiveServices/accounts/deployments@2025-06-01' = {
  parent: aiFoundry
  name: modelDeploymentName
  sku: {
    name: modelSkuName
    capacity: modelCapacity
  }
  properties: {
    model: {
      format: modelFormat
      name: modelName
      version: modelVersion
    }
  }
}

output deploymentName string = modelDeployment.name
output deploymentId string = modelDeployment.id
output foundryResourceId string = foundry.id
output foundryResourceName string = foundry.name
output projectResourceId string = project.id
output projectName string = project.name
