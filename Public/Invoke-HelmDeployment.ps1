function Invoke-HelmDeployment {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]$ClusterName,
        [Parameter(Mandatory)]$ResourceGroup,
        [Parameter(Mandatory)]$ChartPath,
        [Parameter(Mandatory)]$ReleaseName,
        [Parameter(Mandatory)]$SmokeTestUrl
    )
    
    az aks get-credentials -n $ClusterName -g $ResourceGroup --overwrite-existing
    
    helm lint $ChartPath
    if ($LASTEXITCODE -ne 0) { throw "Helm lint failed" }
    
    $chartVersion = (Get-Date -Format "yyyy.MM.dd") + "." + ($env:BUILD_BUILDID ?? "local")
    helm package $ChartPath --version $chartVersion
    
    helm upgrade --install $ReleaseName $ChartPath --wait --timeout 10m
    
    $body = @{release=$ReleaseName; version=$chartVersion; timestamp=((Get-Date).ToString("o"))} | ConvertTo-Json
    Invoke-RestMethod -Uri $SmokeTestUrl -Method Post -Body $body -ContentType "application/json"
}