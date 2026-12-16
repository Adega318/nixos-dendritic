{ config, ... }:
{
  configurations.homeManager.dean = {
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
          latex
          librewolf
          plasma-manager
          udiskie

          # DEV
          dev
          opencode
          ghostty
          herdr
          rustpkgs

          # GAMES
          heroic
          lutris

          # OFFICE
          anki
          obsidian
          onlyoffice
          portfolio
        ];

        plasma-manager = {
          override = true;
          defaultTerminal = "ghostty";
          layouts = [ { layout = "es"; } ];
        };

        home.packages = with pkgs; [
          winboat # windows as a container
          nextcloud-client # nextcloud desktop
          yacreader # comic reader
          dbeaver-bin # db manager
          qbittorrent-enhanced # torrent
          teams-for-linux # teams
          bruno # package sender
        ];
      };
  };
}
