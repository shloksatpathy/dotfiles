# Dotfiles (Windows)

Native Windows 11 version of the Linux setup on the `main` branch: Scoop instead of Nix, PowerShell 7 instead of zsh.

## Install

In Windows PowerShell (not as administrator, and not PowerShell 7):

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
irm get.scoop.sh | iex
scoop install git
git clone -b windows https://github.com/shloksatpathy/dotfiles.git $HOME\dotfiles
cd $HOME\dotfiles
.\install.ps1
```

Accept the admin prompts (Visual C++ runtime, widgets policy), then sign out and back in. The script is for first-time setup. Keep the clone where it is, because the configs link into it.

## What it sets up

- **Terminal:** WezTerm nightly, borderless, running PowerShell 7 with Starship, zoxide, fzf (`Ctrl+T`, `Ctrl+R`, `Alt+C`), history suggestions, direnv and the Linux aliases
- **Editor:** Neovim 0.12.4 (held at that version) with the same plugins, pinned by `lazy-lock.json`
- **Git:** same identity, aliases and defaults
- **Development:** MinGW GCC, Make, CMake, Rust (GNU toolchain), Node 22, Python 3.13, uv, gh, lazygit
- **Desktop:** `Ctrl+Alt+Space` for WezTerm, wallpaper and lock screen, dark theme, auto-hidden taskbar, no desktop icons, search box, widgets or Task View button

`Win+L` locks the screen, as built into Windows. Move the borderless WezTerm window with `Win`+arrow keys.

## Differences from Linux

- Versions other than Neovim are whatever Scoop has at install time. Update with `scoop update *`.
- No Nix language server or `nixfmt`, since neither has a Windows build.
- No herdr, htop, btop or fastfetch.
- No Do Not Disturb shortcut and no automatic lock after idle.
- `direnv` has no `use flake`.
- `tree` is the Windows built-in, with different options.

## Branches

Shared configs are Neovim, WezTerm and the wallpaper. Copy fixes between `main` and `windows` with `git cherry-pick`.
