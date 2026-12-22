{ config, ... }:
{
  configurations.nixos.sam = {
    # System options
    stateVersion = "26.05";
    wallpaper = ../../../wallpapers/linux_atari.png;
    base16Scheme = "gruvbox-dark-hard";

    # Modules
    module = {
      # HACK: remove this packages when not needed
      nixpkgs.config.permittedInsecurePackages = [
        "python3.14-python-jose-3.5.0"
      ];

      imports = with config.flake.modules.nixos; [
        appimage
        bluetooth
        docker
        plymouth
        podman
        wacom
        zmk

        # CORE
        core

        # DESKTOP
        sddm
        kde
        desktop
        bitwarden
        keebart
        proton

        # SERVICES
        cockpit
        glances
        tailscale
      ];

      openssh.extraConfig = ''
        Host ssh-gitea.eadega.com
          ProxyCommand cloudflared access ssh --hostname %h
      '';

      cockpit.openTailscale = true;
      glances.openTailscale = true;
    };
  };
}
