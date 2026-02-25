$script:ConfigFile = Join-Path $PSScriptRoot 'Azure-pwsh-k8s-orchestrator.psd1'
$script:Configuration = Import-PowerShellDataFile -Path $script:ConfigFile

function Get-K8sContext {
    $ctx = kubectl config current-context 2>$null
    if (-not $ctx) { throw 'No Kubernetes context found' }
    return $ctx
}

Get-ChildItem -Path "$PSScriptRoot\Public\*.ps1" | ForEach-Object { . $_.FullName }

Export-ModuleMember -Function @('Invoke-Module', 'New-ContainerImage', 'Deploy-HelmRelease')