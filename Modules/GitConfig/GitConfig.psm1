# try {
#     $commonModule = Join-Path $PSScriptRoot '..\Common\Common.psm1'
#     $commonResolved = Resolve-Path $commonModule -ErrorAction SilentlyContinue
#     if ($commonResolved) { Import-Module $commonResolved.Path -Force } else { throw "Common module not found: $commonModule" }
# } catch {
#     throw "Failed to import Common module: $_"
# }

Import-Module "$PSScriptRoot\..\Common\Common.psm1"

function Write-GitConfig {
    param(
        [string]$Path,
        [string]$UserName,
        [string]$Email
    )
    Backup-IfExists -Path $Path

    $template = @'
[alias]
  lsold = log --graph --pretty=format:"%C(yellow)%h%Cred%d\ %Creset%s%Cblue\ [%cn]" --decorate
  lsCommitter = log --graph --pretty=format:'%C(yellow)%h%C(red)%d %Creset%s%C(blue) [%cn]' --decorate
  ls = log --graph --pretty=format:'%C(yellow)%h%C(red)%d %Creset%s%C(blue) [%an]' --decorate
  ll = log --pretty=format:'%C(yellow)%h%C(red)%d %Creset%s%C(blue) [%an]' --decorate --numstat
  dl = "!git ll -1"
  dlc = diff --cached HEAD^
  la = "!git config -l | grep alias | cut -c 7-"
  f = "!git ls-files | grep -i"
  fl = log -u
  rank = "!git shortlog -sn --no-merges" # | lolcat"
  rank120 = "!git shortlog -sn --no-merges --since=\"120 days ago\" " # | lolcat"
  # reviews = "!sh -c \"git for-each-ref --format='%%(committerdate:short) %%(authorname)' refs/heads/* | grep '#' | sort | uniq -c\""
  commits120 =  "!sh -c 'git rev-list --count --since=\"120 days ago\" HEAD'"
[user]
  email = __EMAIL__
  name = __NAME__
[credential]
  helper = manager
[difftool "sourcetree"]
  cmd = "'' "
[mergetool "sourcetree"]
  cmd = "'' "
  trustExitCode = true
[init]
  defaultBranch = main
[url "https://github.com/"]
  insteadOf = git@github.com:
'@

    $content = $template -replace '__NAME__', $UserName -replace '__EMAIL__', $Email
    Safe-OutFile -Path $Path -Content $content
    Write-Output "Wrote $Path"
}

function Ensure-GitGlobals {
    param(
        [string]$UserName,
        [string]$Email
    )
    git config --global user.name $UserName
    git config --global user.email $Email
}

Export-ModuleMember -Function Backup-IfExists,Write-GitConfig,Ensure-GitGlobals
