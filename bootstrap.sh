#!/usr/bin/env bash
# First-time setup on a fresh Ubuntu 24.04 machine.
set -euo pipefail
cd "$(dirname "$0")"

sudo apt-get update
sudo apt-get install -y curl git gpg xz-utils zsh

curl -fsSL https://apt.fury.io/wez/gpg.key | sudo gpg --dearmor -o /usr/share/keyrings/wezterm-fury.gpg
sudo chmod 644 /usr/share/keyrings/wezterm-fury.gpg
echo 'deb [signed-by=/usr/share/keyrings/wezterm-fury.gpg] https://apt.fury.io/wez/ * *' | sudo tee /etc/apt/sources.list.d/wezterm.list
sudo apt-get update
sudo apt-get install -y wezterm-nightly

curl -fsSL https://nixos.org/nix/install | sh -s -- --daemon
echo 'experimental-features = nix-command flakes' | sudo tee -a /etc/nix/nix.conf
sudo systemctl restart nix-daemon
. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

nix run home-manager/release-26.05 -- switch --impure --flake .#ideapad

"$HOME/.nix-profile/bin/rustup" default stable
chsh -s /usr/bin/zsh
