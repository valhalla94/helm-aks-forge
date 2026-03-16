function Invoke-SmokeTest {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory=$true)]
    [string]$FunctionUrl,
    [Parameter(Mandatory=$true)]
    [string]$FunctionKey,
    [Parameter(Mandatory=$true)]
    [string]$DeploymentName,
    [int]$TimeoutSec = 300
  )
  try {
    Write-ADOLog -Message "Triggering smoke test for $DeploymentName"
    $headers = @{
      "x-functions-key" = $FunctionKey
      "Content-Type" = "application/json"
    }
    $body = @{ deploymentName = $DeploymentName; timestamp = (Get-Date -Format "o") } | ConvertTo-Json
    $result = Invoke-RestMethod -Uri $FunctionUrl -Method Post -Headers $headers -Body $body -TimeoutSec $TimeoutSec
    Write-ADOLog -Message "Smoke test passed: $($result.status)"
    return $result
  }
  catch {
    Write-ADOLog -Message "Smoke test failed: $_" -Level Error
    throw
  }
}