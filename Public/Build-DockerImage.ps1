function Build-DockerImage {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]$ImageName,
        [Parameter(Mandatory)]$Tag,
        [Parameter(Mandatory)]$RegistryName,
        $ContextPath = "."
    )
    
    $acrLoginServer = "$RegistryName.azurecr.io"
    $imageFqdn = "$acrLoginServer/$ImageName`:$Tag"
    
    Write-Host "##vso[task.setvariable variable=dockerImageName]$imageFqdn"
    
    docker build -t $imageFqdn $ContextPath
    if ($LASTEXITCODE -ne 0) { throw "Docker build failed" }
    
    az acr login --name $RegistryName
    docker push $imageFqdn
    if ($LASTEXITCODE -ne 0) { throw "ACR push failed" }
    
    return $imageFqdn
}