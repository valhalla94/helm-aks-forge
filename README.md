# helm-aks-forge 🔨⚓

[![CI PowerShell Checks](https://github.com/valhalla94/helm-aks-forge/actions/workflows/ci.yml/badge.svg)](https://github.com/valhalla94/helm-aks-forge/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B%20%7C%207%2B-5391FE.svg?logo=powershell)](https://github.com/PowerShell/PowerShell)
[![Azure AKS](https://img.shields.io/badge/Azure_AKS-0089D6.svg?logo=microsoftazure)](https://azure.microsoft.com/)

**helm-aks-forge** is an enterprise-ready PowerShell automation tool designed for orchestrating **Docker image builds**, **Helm chart packaging**, and **AKS deployments** within Azure DevOps CI/CD pipelines.

---

## 📐 Architecture Overview

```
┌────────────────────────────────────────────────────────┐
│              Azure DevOps PowerShell Task              │
└──────────────────────────┬─────────────────────────────┘
                           │ Invokes helm-aks-forge
                           ▼
 ┌───────────────────────────────────────────────────┐
 │               helm-aks-forge Core                 │
 ├───────────────────┬───────────────────────────────┤
 │ Test-Prerequisites│ Initialize-ADOVariables       │
 └─────────┬─────────┴───────────────┬───────────────┘
           │                         │
           ▼                         ▼
 ┌───────────────────┐     ┌───────────────────┐     ┌───────────────────┐
 │ Build-DockerImage │ ──► │ Test-HelmChart    │ ──► │ Invoke-HelmDeploy │
 └───────────────────┘     └───────────────────┘     └───────────────────┘
```

---

## ✨ Key Features

- **Docker Image Automation**: Automated Docker image building, tagging, and authenticated pushing to Azure Container Registry (ACR).
- **Helm Chart Linting & Versioning**: Automatic chart linting (`helm lint`), validation, and dynamic semver version bumping.
- **Orchestrated AKS Deployment**: Helm release deployment with automated release lock waiting and post-deployment smoke testing.
- **Azure DevOps Pipeline Native**: Native logging formatted for Azure DevOps (`##vso[task.logissue]`) and dynamic variable initialization.
- **Robust Error Handling**: Exponential retry wrapper (`Invoke-WithRetry`) and detailed error reporting (`Write-ErrorDetail`).

---

## 📁 Repository Structure

```
helm-aks-forge/
├── .github/
│   └── workflows/
│       └── ci.yml                     # GitHub Actions CI workflow
├── Config/
│   └── ForgeConfig.psd1               # Default environment configuration
├── Private/                           # Internal helper functions
│   ├── Clear-OrphanedHelmSecrets.ps1
│   ├── ConvertTo-MarkdownHelp.ps1
│   ├── Initialize-ADOVariables.ps1
│   ├── Invoke-WithRetry.ps1
│   ├── Set-HelmChartVersion.ps1
│   ├── Test-ACRConnectivity.ps1
│   ├── Test-HelpCoverage.ps1
│   ├── Test-HelmChart.ps1
│   ├── Test-Prerequisites.ps1
│   ├── Wait-HelmReleaseLock.ps1
│   ├── Write-ADOLog.ps1
│   └── Write-ErrorDetail.ps1
├── Public/                            # Public Cmdlets
│   ├── Build-DockerImage.ps1
│   ├── Invoke-HelmDeployment.ps1
│   ├── Invoke-Module.ps1
│   └── Invoke-SmokeTest.ps1
├── scripts/                           # Utility execution scripts
├── tests/
│   └── test_module.ps1                # Module test runner
├── build.ps1                          # Module build script
├── install-deps.ps1                   # Module dependency installer
├── module.psd1                        # PowerShell Module Manifest
├── module.psm1                        # PowerShell Module Script
├── .gitignore
├── LICENSE                            # MIT License
└── README.md
```

---

## 🚀 Quick Start

### Installation

```powershell
# Clone repository
git clone https://github.com/valhalla94/helm-aks-forge.git
cd helm-aks-forge

# Install Az & Helm dependencies
./install-deps.ps1

# Import module
Import-Module ./module.psd1
```

### Usage Example

```powershell
# Build Docker image and deploy Helm chart to AKS
Invoke-Module `
    -ResourceGroup "rg-aks-forge-prod" `
    -ClusterName "aks-forge-01" `
    -RegistryName "aksforgeprodacr" `
    -ChartPath "./charts/myapp" `
    -AppName "myapp"
```

---

## 🧪 Testing

Run module tests locally with PowerShell:

```powershell
pwsh ./tests/test_module.ps1
```

---

## 📄 License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for details.
