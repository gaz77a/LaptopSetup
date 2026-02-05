#!/usr/bin/env pwsh
<#
Launcher script for the Installer module.

This script imports the `Installer` module and runs the main steps.
Run from an elevated PowerShell prompt.
#>

Import-Module "$PSScriptRoot\Modules\Common\Common.psm1"
Import-Module "$PSScriptRoot\Modules\Installer\Installer.psm1"
Import-Module "$PSScriptRoot\Modules\GitConfig\GitConfig.psm1"
# Import-Module "$PSScriptRoot\Modules\BashRc\BashRc.psm1"

Test-IsAdmin

Write-Output "Ensuring Chocolatey and packages are installed..."
Install-Chocolatey

$packages = @(
    # 'visualstudio2026community',
    'vscode',
    'postman',
    'git',
    'azure-cli',
    'awscli'
)

Install-Packages -Packages $packages

# # Dotfile paths
# $userProfile = $env:USERPROFILE
# $gitconfigPath = Join-Path $userProfile '.gitconfig'
# $bashrcPath = Join-Path $userProfile '.bashrc'

# $gitUser = 'gaz77a'
# $gitEmail = 'gaz77a@gmail.com'

# Write-GitConfig -Path $gitconfigPath -UserName $gitUser -Email $gitEmail
# Ensure-GitGlobals -UserName $gitUser -Email $gitEmail
# Write-BashRc -Path $bashrcPath

# Write-Output "All done. Re-run this script any time; it is safe to re-run."
