function Wait-HelmReleaseLock {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$ReleaseName,
        [Parameter()][int]$TimeoutSeconds = 300,
        [Parameter()][int]$RetrySeconds = 10
    )
    
    $elapsed = 0
    do {
        $status = helm status $ReleaseName 2>$null | Select-String -Pattern "STATUS:\s+(\w+)" | ForEach-Object { $_.Matches.Groups[1].Value }
        if ($status -ne "pending-install" -and $status -ne "pending-upgrade") {
            Write-Verbose "Release $ReleaseName is not locked (status: $status)"
            return $true
        }
        Write-Host "Waiting for release $ReleaseName to exit pending state... (${elapsed}s/${TimeoutSeconds}s)"
        Start-Sleep -Seconds $RetrySeconds
        $elapsed += $RetrySeconds
    } while ($elapsed -lt $TimeoutSeconds)
    
    throw "Timeout waiting for Helm release lock on $ReleaseName after ${TimeoutSeconds}s"
}