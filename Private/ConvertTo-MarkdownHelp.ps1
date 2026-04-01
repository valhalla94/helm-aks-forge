<#
.SYNOPSIS
    Converts comment-based help to markdown documentation.
#>
[CmdletBinding()]
param(
    [string]$PublicPath = "$PSScriptRoot/../Public",
    [string]$OutputPath = "$PSScriptRoot/../../docs"
)
New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
Get-ChildItem -Path $PublicPath -Filter '*.ps1' | ForEach-Object {
    $tokens = $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseFile($_.FullName, [ref]$tokens, [ref]$errors)
    $help = $ast.GetHelpContent()
    if ($help.Synopsis) {
        $content = "# $($_.BaseName)`n`n## Synopsis`n$($help.Synopsis)`n`n## Description`n$($help.Description)"
        $content | Out-File -FilePath "$OutputPath/$($_.BaseName).md" -Encoding utf8
    }
}
Write-ADOLog -Message "Generated markdown help in $OutputPath"