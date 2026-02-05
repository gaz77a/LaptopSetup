function Backup-IfExists {
    param([string]$Path)
    if (Test-Path $Path) {
        $stamp = (Get-Date).ToString('yyyyMMddHHmmss')
        $bak = "${Path}.bak.${stamp}"
        Copy-Item $Path $bak -Force
        Write-Output "Backed up existing $Path -> $bak"
    }
}

function Test-IsAdmin {
    $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltinRole]::Administrator)
    if (-not $isAdmin) {
        throw "This operation requires elevation (run as Administrator)."
    }
}

function Safe-OutFile {
    param(
        [string]$Path,
        [string]$Content,
        [System.Text.Encoding]$Encoding = [System.Text.Encoding]::UTF8
    )
    $dir = Split-Path $Path -Parent
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    $Content | Out-File -FilePath $Path -Encoding UTF8 -Force
}

function Ensure-Command {
    param(
        [string]$CommandName
    )
    return [bool](Get-Command $CommandName -ErrorAction SilentlyContinue)
}

Export-ModuleMember -Function Backup-IfExists,Test-IsAdmin
