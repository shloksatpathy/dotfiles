{ config, pkgs, ... }:

{
 imports = [
  ../../modules/packages.nix
  ../../modules/fonts.nix
  ../../modules/shell.nix
  ../../modules/development.nix
  ../../modules/environment.nix
  ../../modules/desktop.nix

  ../../modules/programs/git.nix
  ../../modules/programs/herdr.nix
  ../../modules/programs/starship.nix
  ../../modules/programs/neovim.nix
  ../../modules/programs/fzf.nix
  ../../modules/programs/wezterm.nix
  ../../modules/programs/zoxide.nix
]; 

  # Read from the environment so the config works for any user.
  # Needs --impure; the Makefile and bootstrap.sh pass it.
  home.username =
    let user = builtins.getEnv "USER";
    in if user != "" then user else throw "USER is unset; run with --impure";
  home.homeDirectory =
    let home = builtins.getEnv "HOME";
    in if home != "" then home else throw "HOME is unset; run with --impure";

  home.stateVersion = "25.05";

  programs.home-manager.enable = true;
}
