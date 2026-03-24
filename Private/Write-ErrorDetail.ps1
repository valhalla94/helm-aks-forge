function Write-ErrorDetail {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Message,
        [Parameter()]
        [string]$ErrorCode = 'HELMFORGE001',
        [Parameter()]
        [System.Management.Automation.ErrorRecord]$ErrorRecord
    )
    begin {
        $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    }
    process {
        $formatted = "[$timestamp] [$ErrorCode] $Message"
        if ($ErrorRecord) {
            $formatted += " | Exception: $($ErrorRecord.Exception.Message)"
        }
        Write-ADOLog -Message $formatted -Level Error
        if ($env:SYSTEM_DEBUG -eq 'true') {
            Write-Host "##vso[task.logissue type=error]$formatted"
        }
    }
}