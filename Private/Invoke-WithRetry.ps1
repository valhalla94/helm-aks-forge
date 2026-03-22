function Invoke-WithRetry {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [scriptblock]$ScriptBlock,
        [int]$MaxRetries = 3,
        [int]$DelaySeconds = 5,
        [string]$Operation = 'Operation'
    )
    
    $attempt = 0
    do {
        $attempt++
        try {
            Write-Verbose "Attempting $Operation (try $attempt/$MaxRetries)"
            return & $ScriptBlock
        }
        catch {
            if ($attempt -eq $MaxRetries) { throw }
            Write-Warning "$Operation failed: $_. Retrying in ${DelaySeconds}s..."
            Start-Sleep -Seconds $DelaySeconds
        }
    } while ($attempt -lt $MaxRetries)
}