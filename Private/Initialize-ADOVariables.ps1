function Initialize-ADOVariables {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$ConfigPath = './Config/ForgeConfig.psd1'
    )
    
    if (-not (Test-Path $ConfigPath)) {
        throw "Configuration file not found: $ConfigPath"
    }
    
    $config = Import-PowerShellDataFile -Path $ConfigPath
    
    if ($env:TF_BUILD -or $env:AGENT_ID) {
        Write-Host "##vso[task.setvariable variable=ACR_NAME;isOutput=true]$($config.Azure.ACR.Name)"
        Write-Host "##vso[task.setvariable variable=AKS_NAME;isOutput=true]$($config.Azure.AKS.Name)"
        Write-Host "##vso[task.setvariable variable=AKS_RG;isOutput=true]$($config.Azure.AKS.ResourceGroup)"
        Write-Host "##vso[task.setvariable variable=HELM_TIMEOUT]$($config.Helm.Timeout)"
        Write-Host "##vso[task.setvariable variable=AZURE_SUBSCRIPTION_ID]$($config.Azure.SubscriptionId)"
        Write-Host "##vso[task.setvariable variable=AZURE_SERVICE_CONNECTION]$($config.Azure.ServiceConnection)"
    }
    
    return $config
}