# helm-aks-forge

PowerShell automation tool for orchestrating Docker builds, Helm chart packaging, and AKS deployments within Azure DevOps pipelines.

## Purpose
Streamline CI/CD workflows by integrating Azure Functions for validation and managing Kubernetes resources via Helm.

## Features
- Automates Docker image builds and pushes to Azure Container Registry
- Manages Helm chart versioning and linting before deployment
- Deploys applications to AKS clusters using secure Kubernetes contexts
- Triggers Azure Functions for post-deployment smoke testing
- Integrates natively with Azure DevOps pipeline tasks

## Installation
```powershell
Import-Module .\module.psd1
```

## Usage
```powershell
Invoke-Module -ResourceGroup 'myRG' -ClusterName 'myAks' -RegistryName 'myAcr' -ChartPath '.\chart' -AppName 'myapp'
```