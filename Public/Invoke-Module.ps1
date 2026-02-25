function Invoke-Module {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)]$ResourceGroup,
        [Parameter(Mandatory)]$ClusterName,
        [Parameter(Mandatory)]$RegistryName,
        [Parameter(Mandatory)]$ChartPath,
        [Parameter(Mandatory)]$AppName,
        $ImageTag = $(Get-Date -Format 'yyyyMMddHHmmss')
    )
    
    Connect-AzAccount -Identity -ErrorAction Stop | Out-Null
    Import-AzAksCredential -ResourceGroupName $ResourceGroup -Name $ClusterName -Force -ErrorAction Stop
    
    $image = "$RegistryName.azurecr.io/$AppName`:$ImageTag"
    Write-Host "Building container image: $image"
    az acr build --registry $RegistryName --image $image .
    
    if (Test-Path $ChartPath) {
        Write-Host "Packaging Helm chart..."
        helm lint $ChartPath
        helm package $ChartPath --destination ./packages
        $pkg = Get-ChildItem ./packages/*.tgz | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        
        if ($PSCmdlet.ShouldProcess($AppName, 'Deploy Helm chart to AKS')) {
            helm upgrade --install $AppName $pkg.FullName --set image.tag=$ImageTag
            if ($script:Configuration.SmokeTestUri) {
                Invoke-RestMethod -Uri $script:Configuration.SmokeTestUri -Method POST -Body (@{app=$AppName; tag=$ImageTag} | ConvertTo-Json) -ContentType 'application/json'
            }
        }
    }
}