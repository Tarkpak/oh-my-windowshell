# Remove built-in aliases that conflict with git aliases
Remove-Alias -Name gl -Force -ErrorAction SilentlyContinue
Remove-Alias -Name gp -Force -ErrorAction SilentlyContinue

# ============================================
# Custom Aliases
# ============================================
function ys { yarn serve }
Set-Alias -Name .. -Value Set-LocationParent -Force
function Set-LocationParent { Set-Location .. }
Set-Alias -Name p -Value pnpm -Force
function wsld { wsl --shutdown }
function cyolo { ccr code -c --dangerously-skip-permissions }
function yo {
    $env:HTTP_PROXY='http://127.0.0.1:10808'
    $env:HTTPS_PROXY='http://127.0.0.1:10808'
    claude --dangerously-skip-permissions
}

# ============================================
# Git Aliases (延迟加载)
# ============================================
$Global:GitAliasesLoaded = $false

function Load-GitAliases {
    if ($Global:GitAliasesLoaded) { return }
    $Global:GitAliasesLoaded = $true
    
    $Global:git_current_branch = { git rev-parse --abbrev-ref HEAD 2>$null }
    $Global:git_main_branch = {
        foreach ($ref in @('refs/heads/main', 'refs/heads/master')) {
            if (git show-ref --verify $ref 2>$null) { return $ref.Split('/')[-1] }
        }
        return 'master'
    }
}

Set-Alias -Name g -Value git -Force

$gitAliases = @{
    'ga' = 'git add'
    'gaa' = 'git add --all'
    'gb' = 'git branch'
    'gba' = 'git branch -a'
    'gbd' = 'git branch -d'
    'gco' = 'git checkout'
    'gcb' = 'git checkout -b'
    'gc' = 'git commit -v'
    'gcmsg' = 'git commit -m'
    'gca' = 'git commit -v -a'
    'gcp' = 'git cherry-pick'
    'gcpa' = 'git cherry-pick --abort'
    'gcpc' = 'git cherry-pick --continue'
    'gd' = 'git diff'
    'gds' = 'git diff --staged'
    'gf' = 'git fetch'
    'gfo' = 'git fetch origin'
    'glog' = 'git log --oneline --decorate --graph'
    'gloga' = 'git log --oneline --decorate --graph --all'
    'gl' = 'git pull'
    'gp' = 'git push'
    'gpf' = 'git push --force-with-lease'
    'grb' = 'git rebase'
    'grbi' = 'git rebase -i'
    'grba' = 'git rebase --abort'
    'grbc' = 'git rebase --continue'
    'grh' = 'git reset'
    'grhh' = 'git reset --hard'
    'gsta' = 'git stash push'
    'gstp' = 'git stash pop'
    'gstl' = 'git stash list'
    'gst' = 'git status'
    'gss' = 'git status -s'
    'gsw' = 'git switch'
    'gswc' = 'git switch -c'
    'gm' = 'git merge'
    'gma' = 'git merge --abort'
    'grs' = 'git restore'
    'grst' = 'git restore --staged'
}

foreach ($alias in $gitAliases.Keys) {
    $cmd = $gitAliases[$alias]
    Set-Item -Path "function:$alias" -Value ([scriptblock]::Create("Load-GitAliases; $cmd `$args"))
}

# 特殊函数
function gbD { Load-GitAliases; git branch -D $args }
function gcm { Load-GitAliases; git checkout (& $Global:git_main_branch) }
function gc! { Load-GitAliases; git commit -v --amend $args }
function gcan! { Load-GitAliases; git commit -v -a --no-edit --amend $args }
function gpsup { Load-GitAliases; git push --set-upstream origin (& $Global:git_current_branch) }

# ============================================
# Linux 风格别名
# ============================================
Set-Alias -Name ll -Value Get-ChildItem
function la { Get-ChildItem -Force @args }
function rm { Remove-Item -Recurse -Force @args }

# ============================================
# Keybindings
# ============================================
Set-PSReadLineKeyHandler -Chord Ctrl+u -Function BackwardDeleteLine

# ============================================
# Starship
# ============================================
$ENV:STARSHIP_CACHE = "$HOME\.starship\cache"
Invoke-Expression (&starship init powershell)


# Zoxide (z 命令)
Invoke-Expression (& { (zoxide init powershell) -join "`n" })
