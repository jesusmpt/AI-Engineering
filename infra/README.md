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
