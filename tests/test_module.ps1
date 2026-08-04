# PowerShell Test Runner for helm-aks-forge
$ErrorActionPreference = 'Stop'

Write-Host "=== Running helm-aks-forge Module Test Suite ===" -ForegroundColor Cyan

$scriptRoot = Split-Path -Path $PSScriptRoot -Parent

$psFiles = Get-ChildItem -Path $scriptRoot -Recurse -Filter '*.ps1'
$psmFiles = Get-ChildItem -Path $scriptRoot -Recurse -Filter '*.psm1'
$psdFiles = Get-ChildItem -Path $scriptRoot -Recurse -Filter '*.psd1'

$allFiles = $psFiles + $psmFiles + $psdFiles

foreach ($file in $allFiles) {
    Write-Host "Checking PowerShell syntax: $($file.Name)..."
    $errors = $null
    $null = [System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$null, [ref]$errors)
    if ($errors.Count -gt 0) {
        Write-Error "Syntax error found in file $($file.FullName): $($errors[0].Message)"
        exit 1
    }
}

Write-Host "Importing module manifest..." -ForegroundColor Green
try {
    $manifest = Import-PowerShellDataFile -Path (Join-Path $scriptRoot 'module.psd1')
    Write-Host "Module manifest loaded successfully. Version: $($manifest.ModuleVersion)"
} catch {
    Write-Error "Failed to import module manifest: $_"
    exit 1
}

Write-Host "✅ All helm-aks-forge PowerShell tests passed!" -ForegroundColor Green
