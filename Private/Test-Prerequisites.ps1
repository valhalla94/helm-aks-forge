function Test-Prerequisites {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$AksClusterName,
        [Parameter(Mandatory)]
        [string]$ResourceGroup,
        [version]$MinAzVersion = '2.50.0'
    )
    
    $tools = @{ az = 'Azure CLI'; helm = 'Helm'; docker = 'Docker'; kubectl = 'Kubectl' }
    foreach ($cmd in $tools.Keys) {
        if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
            throw "Missing prerequisite: $($tools[$cmd])"
        }
    }
    
    $currentAz = (az version --query 'azure-cli' -o tsv) -as [version]
    if ($currentAz -lt $MinAzVersion) {
        throw "Azure CLI $MinAzVersion+ required (found $currentAz)"
    }
    
    $ctx = kubectl config current-context 2>$null
    if ($ctx -notmatch [regex]::Escape($AksClusterName)) {
        Write-Verbose "Configuring kubectl context for $AksClusterName"
        az aks get-credentials -n $AksClusterName -g $ResourceGroup --overwrite-existing | Out-Null
    }
    
    return $true
}