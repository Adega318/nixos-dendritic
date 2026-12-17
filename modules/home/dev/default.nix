{ config, ... }:
{
  flake.modules.homeManager.dev.imports = with config.flake.modules.homeManager; [
    nixvim
    antigravity
    common-packages
    direnv
    ghostty
    git
    zed
    zoxide
    zsh
  ];
}
