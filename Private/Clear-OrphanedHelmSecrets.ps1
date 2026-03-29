function Clear-OrphanedHelmSecrets {
    [CmdletBinding(SupportsShouldProcess)]
    param(
        [Parameter(Mandatory)][string]$Namespace,
        [Parameter()][int]$RetentionDays = 7
    )
    
    $cutoff = (Get-Date).AddDays(-$RetentionDays)
    $json = kubectl get secrets -n $Namespace -l owner=helm --output=json 2>$null
    if (-not $json) { return }
    
    $secrets = $json | ConvertFrom-Json | Select-Object -ExpandProperty items |
        Where-Object { 
            $created = [datetime]::Parse($_.metadata.creationTimestamp)
            $created -lt $cutoff -and $_.type -eq "helm.sh/release.v1"
        }
    
    foreach ($secret in $secrets) {
        $name = $secret.metadata.name
        if ($PSCmdlet.ShouldProcess($name, "Delete orphaned Helm secret")) {
            kubectl delete secret $name -n $Namespace --ignore-not-found=true 2>$null
            Write-Host "Cleaned up orphaned Helm secret: $name"
        }
    }
}