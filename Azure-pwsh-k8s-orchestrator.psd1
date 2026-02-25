@{
    DefaultResourceGroup = 'rg-helm-aks-forge'
    DefaultCluster = 'aks-forge-01'
    DefaultRegistry = 'helmaksforgeacr'
    SmokeTestUri = 'https://helm-aks-validator.azurewebsites.net/api/validate'
    HelmTimeout = '10m0s'
    DockerBuildArgs = @{
        NO_CACHE = 'false'
    }
}