# AI-Engineering - Foundry Bicep

The source of truth is `infra/main.bicep`. `infra/parameters/dev.bicepparam` supplies environment-specific parameters. Variables in main.bicep derive names and tags.

- Subscription: `ef615c63-502d-4154-a4ec-5949a9254b49`
- Region: `swedencentral`
- Resource group: `rg-ai-engineering-dev`
- Derived account: `aif-aiengineering-dev-001`
- Derived project: `ai-engineering-dev`

## Deploy from PowerShell (repository root)

```powershell
az login
az account set --subscription 'ef615c63-502d-4154-a4ec-5949a9254b49'
az group create --name rg-ai-engineering-dev --location swedencentral
az bicep build --file infra/main.bicep
az deployment group what-if --resource-group rg-ai-engineering-dev --template-file infra/main.bicep --parameters infra/parameters/dev.bicepparam
# Review what-if first:
az deployment group create --resource-group rg-ai-engineering-dev --template-file infra/main.bicep --parameters infra/parameters/dev.bicepparam
```

## Override a parameter without changing the parameter file

```powershell
az deployment group what-if --resource-group rg-ai-engineering-dev --template-file infra/main.bicep --parameters infra/parameters/dev.bicepparam --parameters instance=002
```

Check provider registration, regional availability, account name uniqueness, quotas and permissions before deployment. Public network access is enabled for the lab, but local key authentication is disabled. No model deployment or GitHub push is included.

## Para sincronizar github desde code
git add .
git commit -m "Update Foundry Bicep infrastructure"
git push

# Para crear desde CODE
az login --tenant "9ff87f7c-8358-46b5-88bc-d73c09ce789f"

az account set --subscription "ef615c63-502d-4154-a4ec-5949a9254b49"

az account show --output table

#Esta es la forma de desplegar, con AZ y con Powershell

#0. La conexión con AZURE
az login --tenant "9ff87f7c-8358-46b5-88bc-d73c09ce789f"
az account set --subscription "ef615c63-502d-4154-a4ec-5949a9254b49"
az account show --output table

Disconnect-AzAccount
Clear-AzContext -Scope Process -Force
Clear-AzContext -Scope CurrentUser -Force
$tenantId = "9ff87f7c-8358-46b5-88bc-d73c09ce789f"
$subscriptionId = "ef615c63-502d-4154-a4ec-5949a9254b49"

Connect-AzAccount `
    -Tenant $tenantId `
    -Subscription $subscriptionId `
    -UseDeviceAuthentication

#1. Revisar el provider que existe
az provider show `
  --namespace Microsoft.CognitiveServices `
  --query "registrationState" `
  --output tsv

Get-AzResourceProvider `
  -ProviderNamespace Microsoft.CognitiveServices

#2. Si no está registrado:
az provider register --namespace Microsoft.CognitiveServices

Register-AzResourceProvider `
  -ProviderNamespace Microsoft.CognitiveServices

#3. Crear el RG si no existe
az group create `
  --name rg-ai-engineering-dev `
  --location swedencentral

New-AzResourceGroup `
  -Name "rg-ai-engineering-dev" `
  -Location "swedencentral"

#4. Validar el código de Bicep
az bicep build --file infra/main.bicep

#5. Solo si compila:
az deployment group what-if `
  --resource-group rg-ai-engineering-dev `
  --template-file infra/main.bicep `
  --parameters infra/parameters/dev.bicepparam

# Con PS hay 2 formas:
  Get-AzResourceGroupDeploymentWhatIfResult `
  -ResourceGroupName "rg-ai-engineering-dev" `
  -TemplateFile ".\infra\main.bicep" `
  -TemplateParameterFile ".\infra\parameters\dev.bicepparam"

  Get-AzResourceGroupDeploymentWhatIfResult `
  -ResourceGroupName "rg-ai-engineering-dev" `
  -TemplateFile ".\infra\main.bicep" `
  -TemplateParameterFile ".\infra\parameters\dev.bicepparam"

  New-AzResourceGroupDeployment `
  -Name "deploy-foundry-dev" `
  -ResourceGroupName "rg-ai-engineering-dev" `
  -TemplateFile ".\infra\main.bicep" `
  -TemplateParameterFile ".\infra\parameters\dev.bicepparam" `
  -Verbose  -WhatIf

  #6. Despliegue real
  az deployment group create `
  --name deploy-foundry-dev `
  --resource-group rg-ai-engineering-dev `
  --template-file infra/main.bicep `
  
   New-AzResourceGroupDeployment `
  -Name "deploy-foundry-dev" `
  -ResourceGroupName "rg-ai-engineering-dev" `
  -TemplateFile ".\infra\main.bicep" `
  -TemplateParameterFile ".\infra\parameters\dev.bicepparam" `
  -Verbose  