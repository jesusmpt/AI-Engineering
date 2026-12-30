using '../main.bicep'

param location = 'swedencentral'
param environment = 'dev'
param foundryBaseName = 'aif-aiengineering'
param projectBaseName = 'ai-engineering'
param instance = '001'
param publicNetworkAccess = 'Enabled'
param modelDeploymentName = 'gpt-4o-mini'
param modelName = 'gpt-4o-mini'
param modelCapacity = 1
param modelFormat = 'OpenAI'
param modelSkuName = 'GlobalStandard'
param modelVersion = '2024-07-18'
param extraTags = {
  workload: 'foundry-lab'
}
