# First-time setup on a fresh Windows 11 machine. Needs Scoop and Git (see README).
$ErrorActionPreference = "Stop"
$repo = $PSScriptRoot

# Packages
scoop bucket add extras
scoop bucket add versions
scoop bucket add nerd-fonts
scoop install extras/vcredist2022
scoop install pwsh versions/wezterm-nightly nerd-fonts/Hack-NF
scoop install neovim@0.12.4
scoop hold neovim
scoop install gh extras/lazygit starship zoxide fzf extras/psfzf ripgrep fd bat less eza jq yq direnv wget unzip zip
scoop install versions/nodejs22 versions/python313 uv gcc make cmake rustup-gnu
scoop install llvm lua-language-server stylua ruff
npm install -g pyright
rustup default stable

# Configs
New-Item -ItemType Directory -Force "$HOME\.config" | Out-Null
New-Item -ItemType Junction -Force -Path "$HOME\.config\wezterm" -Target "$repo\home\.config\wezterm" | Out-Null
New-Item -ItemType Junction -Force -Path "$env:LOCALAPPDATA\nvim" -Target "$repo\home\.config\nvim" | Out-Null
git config --global include.path "$repo\home\.config\git\config"
$psProfile = pwsh -NoProfile -Command '$PROFILE'
New-Item -ItemType Directory -Force (Split-Path $psProfile) | Out-Null
Set-Content $psProfile ". `"$repo\home\powershell\profile.ps1`""

# Ctrl+Alt+Space launches WezTerm
$shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut("$env:APPDATA\Microsoft\Windows\Start Menu\Programs\WezTerm hotkey.lnk")
$shortcut.TargetPath = "$(scoop prefix wezterm-nightly)\wezterm-gui.exe"
$shortcut.WorkingDirectory = $HOME
$shortcut.Hotkey = "Ctrl+Alt+Space"
$shortcut.Save()

# Wallpaper (fill, like GNOME's zoom)
$wallpaper = "$repo\wallpapers\wallpaper.jpg"
Set-ItemProperty "HKCU:\Control Panel\Desktop" WallpaperStyle "10"
Set-ItemProperty "HKCU:\Control Panel\Desktop" TileWallpaper "0"
Add-Type -Namespace Win32 -Name Desktop -MemberDefinition '[DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern bool SystemParametersInfo(uint action, uint param, string value, uint flags);'
[Win32.Desktop]::SystemParametersInfo(20, 0, $wallpaper, 3) | Out-Null

# Lock screen (WinRT, so this script has to run in Windows PowerShell)
Add-Type -AssemblyName System.Runtime.WindowsRuntime
[Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime] | Out-Null
[Windows.System.UserProfile.LockScreen, Windows.System.UserProfile, ContentType = WindowsRuntime] | Out-Null
$asTask = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { $_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' }
$file = $asTask.MakeGenericMethod([Windows.Storage.StorageFile]).Invoke($null, @([Windows.Storage.StorageFile]::GetFileFromPathAsync($wallpaper))).Result
[System.WindowsRuntimeSystemExtensions]::AsTask([Windows.System.UserProfile.LockScreen]::SetImageFileAsync($file)).Wait()

# Dark theme
$personalize = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
Set-ItemProperty $personalize AppsUseLightTheme 0
Set-ItemProperty $personalize SystemUsesLightTheme 0

# Clean desktop and taskbar
$explorer = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer"
Set-ItemProperty "$explorer\Advanced" HideIcons 1
# Hide the Recycle Bin on its own too, which survives "Show desktop icons" being turned back on
if (-not (Test-Path "$explorer\HideDesktopIcons\NewStartPanel")) { New-Item "$explorer\HideDesktopIcons\NewStartPanel" -Force | Out-Null }
Set-ItemProperty "$explorer\HideDesktopIcons\NewStartPanel" "{645FF040-5081-101B-9F08-00AA002F954E}" 1
Set-ItemProperty "$explorer\Advanced" ShowTaskViewButton 0
Set-ItemProperty "$explorer\Advanced" TaskbarAl 1
Set-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" SearchboxTaskbarMode 0
# Auto-hide the taskbar
$stuckRects = (Get-ItemProperty "$explorer\StuckRects3").Settings
$stuckRects[8] = 3
Set-ItemProperty "$explorer\StuckRects3" Settings $stuckRects
# Widgets can only be turned off by policy, which asks for admin once.
Start-Process reg.exe -Verb RunAs -Wait -ArgumentList "add HKLM\SOFTWARE\Policies\Microsoft\Dsh /v AllowNewsAndInterests /t REG_DWORD /d 0 /f"
Stop-Process -Name explorer
