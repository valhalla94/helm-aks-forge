function Test-ACRConnectivity {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory)]
        [string]$RegistryName,
        [Parameter(Mandatory)]
        [string]$ResourceGroup
    )
    try {
        $acr = Get-AzContainerRegistry -Name $RegistryName -ResourceGroupName $ResourceGroup -ErrorAction Stop
        $creds = Get-AzContainerRegistryCredential -Name $RegistryName -ResourceGroupName $ResourceGroup -ErrorAction Stop
        if ($creds.Username) {
            Write-ADOLog -Message "ACR '$RegistryName' validated successfully" -Level Info
            return $true
        }
        throw "Invalid ACR credentials"
    }
    catch {
        Write-ErrorDetail -Message "ACR connectivity check failed for $RegistryName" -ErrorRecord $_ -ErrorCode 'ACR001'
        return $false
    }
}