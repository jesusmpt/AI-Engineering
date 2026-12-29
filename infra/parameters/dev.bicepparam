using '../main.bicep'

param location = 'swedencentral'
param environment = 'dev'
param foundryBaseName = 'aif-aiengineering'
param projectBaseName = 'ai-engineering'
param instance = '001'
param publicNetworkAccess = 'Enabled'
param extraTags = {
  workload: 'foundry-lab'
}
