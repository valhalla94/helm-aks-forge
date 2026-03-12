function Write-ADOLog {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Message,
        
        [Parameter()]
        [ValidateSet('Error', 'Warning', 'Debug', 'Section')]
        [string]$Level = 'Debug'
    )
    
    switch ($Level) {
        'Error' { Write-Host "##vso[task.logissue type=error]$Message" }
        'Warning' { Write-Host "##vso[task.logissue type=warning]$Message" }
        'Section' { Write-Host "##[section]$Message" }
        default { Write-Host "##[debug]$Message" }
    }
    
    if ($Level -eq 'Error') {
        throw $Message
    }
}