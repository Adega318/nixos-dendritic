{
  flake.modules.homeManager.eza = {
    programs = {
      eza = {
        enable = true;
        icons = "auto";
        git = true;
      };
      zoxide.enable = true;

      # zsh
      zsh.initContent = ''
        lz() { eza -la "$(zoxide query "$@")"; }
      '';

      # bash
      bash.initExtra = ''
        lz() { eza -la "$(zoxide query "$@")"; }
      '';

      # fish
      fish.functions.zl = ''
        lz() { eza -la "$(zoxide query "$@")"; }
      '';
    };
  };
}
