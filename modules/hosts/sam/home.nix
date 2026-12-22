{ config, ... }:
{
  configurations.homeManager.sam = {
    module =
      { pkgs, ... }:
      {
        # HACK: remove permittedInsecurePackages once it's no longer a transitive dependency
        nixpkgs.config.permittedInsecurePackages = [
          "electron-40.10.5"
          "ventoy-1.1.18"
        ];

        # HACK: permit gtk2
        nixpkgs.config.problems.handlers = {
          "gtk+".broken = "warn";
        };

        imports = with config.flake.modules.homeManager; [
          bottles
          discord
          easyeffects
          gtk
          iptv
          latex
          librewolf
          plasma-manager
          udiskie

          # DEV
          dev
          opencode
          herdr
          rustpkgs

          # GAMES
          ff14
          heroic
          lutris
          minecraft
          ryujinx
          veloren

          # OFFICE
          anki
          calibre
          obsidian
          onlyoffice
          portfolio
        ];

        plasma-manager = {
          override = false;
          defaultTerminal = "ghostty";
        };

        home.packages = with pkgs; [
          winboat # windows as a container
          authenticator # Two factor authenticatort
          nextcloud-client # nextcloud desktop
          yacreader # comic reader
          dbeaver-bin # db manager
          qbittorrent-enhanced # torrent
          teams-for-linux # teams
          bruno # package sender
          chromium
          krita # paint
          ventoy # image writer
        ];
      };
  };
}
