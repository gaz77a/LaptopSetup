function Install-Chocolatey {
    if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
        Write-Output "Chocolatey not found. Installing Chocolatey..."
        Set-ExecutionPolicy Bypass -Scope Process -Force
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    } else {
        Write-Output "Chocolatey present. Upgrading Chocolatey to latest..."
        choco upgrade chocolatey -y --no-progress
    }
}

function Install-Packages {
    param(
        [string[]]$Packages
    )
    foreach ($pkg in $Packages) {
        Write-Output "Installing or ensuring package: $pkg"
        choco install $pkg -y --no-progress || choco upgrade $pkg -y --no-progress
    }
}

Export-ModuleMember -Function Install-Chocolatey,Install-Packages
