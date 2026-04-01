<#
.SYNOPSIS
    Validates that all public functions have comment-based help.
#>
[CmdletBinding()]
param(
    [string]$PublicPath = "$PSScriptRoot/../Public"
)
$files = Get-ChildItem -Path $PublicPath -Filter '*.ps1'
$incomplete = $files | Where-Object {
    $tokens = $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile($_.FullName, [ref]$tokens, [ref]$errors)
    $help = $ast.GetHelpContent()
    -not $help.Synopsis -or -not $help.Description
}
if ($incomplete) {
    $names = $incomplete.Name -join ', '
    Write-ErrorDetail -Message "Missing comment-based help in: $names"
    throw "Documentation validation failed"
}
Write-ADOLog -Message "Comment-based help validation passed for $($files.Count) functions"