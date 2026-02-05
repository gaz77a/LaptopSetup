Import-Module "$PSScriptRoot\..\Common\Common.psm1"

function Write-BashRc {
    param([string]$Path)
    Backup-IfExists -Path $Path
    $content = @'
# ~/.bashrc - created by BashRc module
export PATH="$HOME/.local/bin:$PATH"
# Useful aliases
alias ll="ls -alF"
alias gst="git status"
alias gca="git commit --amend"
alias gco="git checkout"
alias gl="git pull"
alias gp="git push"
'@
    Safe-OutFile -Path $Path -Content $content
    Write-Output "Wrote $Path"
}

Export-ModuleMember -Function Write-BashRc
