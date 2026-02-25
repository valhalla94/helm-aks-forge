@{
    RootModule = 'module.psm1'
    ModuleVersion = '1.0.0'
    GUID = '12345678-1234-1234-1234-123456789012'
    Author = 'DevOps Team'
    CompanyName = 'Organization'
    Description = 'PowerShell automation for Docker, Helm and AKS in Azure DevOps'
    PowerShellVersion = '5.1'
    RequiredModules = @('Az.Accounts', 'Az.Aks')
    FunctionsToExport = @('Invoke-Module', 'New-ContainerImage', 'Deploy-HelmRelease')
    CmdletsToExport = @()
    VariablesToExport = @()
    AliasesToExport = @()
}