$ErrorActionPreference = "Stop"

Write-Host "=== FLL Laptop Setup ===" -ForegroundColor Cyan

# Check for WinGet
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "WinGet is not available."
    Write-Host "Update/install 'App Installer' from the Microsoft Store and run this script again."
    exit 1
}

$apps = @(
    @{ Name = "BrickLink Studio"; Id = "BrickLink.Studio" },
    @{ Name = "Git";              Id = "Git.Git" },
    @{ Name = "Python";           Id = "Python.Python.3.14" },
    @{ Name = "Visual Studio Code"; Id = "Microsoft.VisualStudioCode" }
)

foreach ($app in $apps) {

    Write-Host ""
    Write-Host "Installing $($app.Name)..." -ForegroundColor Yellow

    winget install `
        --id $app.Id `
        --exact `
        --source winget `
        --accept-package-agreements `
        --accept-source-agreements
}

Write-Host ""
Write-Host "=== Installation Complete ===" -ForegroundColor Green
Write-Host "Restart PowerShell before testing Git, Python, and VS Code."
