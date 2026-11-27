{
  flake.modules.nixos.appimage = { pkgs, ... }: {
    programs.appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.appimage-run;
    };

    programs.nix-ld.enable = true;
  };
}
