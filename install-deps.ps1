[CmdletBinding()]
param()

$deps = @(
    @{Name='Az.Accounts';Version='2.10.0'},
    @{Name='Az.Aks';Version='5.2.0'},
    @{Name='Az.ContainerRegistry';Version='3.0.0'}
)

foreach ($mod in $deps) {
    if (-not (Get-Module -ListAvailable -Name $mod.Name)) {
        Write-Host "Installing $($mod.Name) v$($mod.Version)..."
        Install-Module -Name $mod.Name -RequiredVersion $mod.Version -Force -Scope CurrentUser
    }
}

$tools = @('docker','helm','kubectl','az')
$tools | ForEach-Object {
    if (-not (Get-Command $_ -ErrorAction SilentlyContinue)) {
        throw "Missing required tool: $_"
    }
}

Write-Host "All dependencies installed and verified."