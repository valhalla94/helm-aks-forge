function Set-HelmChartVersion {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory=$true)]
    [string]$ChartPath,
    [Parameter(Mandatory=$true)]
    [ValidateSet("major","minor","patch")]
    [string]$BumpType = "patch"
  )
  $chartFile = Join-Path $ChartPath "Chart.yaml"
  $lines = Get-Content $chartFile
  for ($i=0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match '^version:\s*([\d\.]+)') {
      $version = $matches[1]
      $parts = $version -split '\.'
      switch($BumpType) {
        "major" { $parts[0] = [int]$parts[0] + 1; $parts[1]=0; $parts[2]=0 }
        "minor" { $parts[1] = [int]$parts[1] + 1; $parts[2]=0 }
        "patch" { $parts[2] = [int]$parts[2] + 1 }
      }
      $newVersion = $parts -join '.'
      $lines[$i] = "version: $newVersion"
      break
    }
  }
  $lines | Set-Content $chartFile
  Write-ADOLog -Message "Bumped chart version: $version -> $newVersion"
  return $newVersion
}