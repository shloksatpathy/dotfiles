# direnv finds its config, data and cache dirs from HOME, which Windows doesn't set.
if (-not $env:HOME) { $env:HOME = $env:USERPROFILE }

$env:EDITOR = "nvim"
$env:VISUAL = "nvim"
$env:PAGER = "bat --plain"
$env:CMAKE_GENERATOR = "MinGW Makefiles"

Set-PSReadLineOption -PredictionSource History -HistoryNoDuplicates -MaximumHistoryCount 100000
# Commands starting with a space stay out of history.
Set-PSReadLineOption -AddToHistoryHandler { param($line) $line -notmatch '^\s' }

Remove-Item Alias:ls, Alias:cat
function ls { eza @args }
function ll { eza -lah @args }
function la { eza -a @args }
function cat { bat @args }
function .. { Set-Location .. }
function ... { Set-Location ../.. }
function .... { Set-Location ../../.. }

Import-Module PSFzf
Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'

Invoke-Expression (&starship init powershell)
Invoke-Expression (& { (zoxide init powershell | Out-String) })
Invoke-Expression "$(direnv hook pwsh)"
