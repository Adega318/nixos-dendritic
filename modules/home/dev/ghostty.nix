{
  flake.modules.homeManager.ghostty = {
    programs.ghostty = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableZshIntegration = true;

      settings = {
        shell-integration-features = "ssh-terminfo,ssh-env";
      };
    };

    # HACK: Ghostty (GTK) doesn't pick up dead keys (´ ¨ ^ etc.) default input method
    systemd.user.sessionVariables.GTK_IM_MODULE = "simple";
  };
}
