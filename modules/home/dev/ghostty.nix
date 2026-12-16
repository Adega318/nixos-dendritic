{
  flake.modules.homeManager.ghostty = {
    programs.ghostty = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;
    };
  };
}
