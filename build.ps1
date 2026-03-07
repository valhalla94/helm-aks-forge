[CmdletBinding()]
param(
    [string]$Configuration = 'Release',
    [string]$OutputPath = './dist'
)

$ErrorActionPreference = 'Stop'
$ModuleName = 'helm-aks-forge'
New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null

$manifest = Import-PowerShellDataFile -Path 'module.psd1'
$version = $manifest.ModuleVersion

@('Public','Private','Config') | ForEach-Object {
    if (Test-Path $_) {
        Copy-Item -Path $_ -Destination "$OutputPath/$_" -Recurse -Force
    }
}

Copy-Item -Path 'module.psd1' -Destination "$OutputPath/$ModuleName.psd1"
Copy-Item -Path 'module.psm1' -Destination "$OutputPath/$ModuleName.psm1"

Write-Host "Build succeeded: $ModuleName v$version -> $OutputPath"