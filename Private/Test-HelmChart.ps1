function Test-HelmChart {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ChartPath,
        
        [Parameter()]
        [switch]$Strict
    )
    
    if (-not (Test-Path $ChartPath)) {
        throw "Chart path not found: $ChartPath"
    }
    
    $chartYaml = Join-Path $ChartPath 'Chart.yaml'
    if (-not (Test-Path $chartYaml)) {
        throw "Chart.yaml missing in $ChartPath"
    }
    
    try {
        $result = helm lint $ChartPath 2>&1
        if ($LASTEXITCODE -ne 0) {
            throw "Helm lint failed: $result"
        }
        
        if ($Strict -and $result -match '\[WARNING\]') {
            throw "Helm lint warnings found in strict mode"
        }
        
        return $true
    }
    catch {
        Write-Error "Chart validation error: $_"
        return $false
    }
}