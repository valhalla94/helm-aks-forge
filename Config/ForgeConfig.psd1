@{
    Environment = 'production'
    Azure = @{
        SubscriptionId = '00000000-0000-0000-0000-000000000000'
        TenantId = '00000000-0000-0000-0000-000000000001'
        ACR = @{
            Name = 'aksforgeprodacr'
            ResourceGroup = 'rg-aks-forge-prod'
            SKU = 'Premium'
        }
        AKS = @{
            Name = 'aks-forge-prod-01'
            ResourceGroup = 'rg-aks-forge-prod'
            NodeResourceGroup = 'rg-aks-forge-prod-nodes'
        }
        ServiceConnection = 'Azure-Prod-ServiceConnection'
    }
    Helm = @{
        ChartPath = './charts'
        Timeout = '10m'
        Atomic = $true
        Wait = $true
    }
    Docker = @{
        BuildContext = '.'
        Dockerfile = 'Dockerfile'
        Platform = 'linux/amd64'
    }
}