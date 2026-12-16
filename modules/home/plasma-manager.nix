{
  inputs,
  ...
}:
{
  flake.modules.homeManager.plasma-manager = { lib, config, ... }: {
    imports = [ inputs.plasma-manager.homeModules.plasma-manager ];

    options.plasma-manager = {
      layouts = lib.mkOption {
        type = lib.types.listOf (
          lib.types.submodule {
            options = {
              layout = lib.mkOption { type = lib.types.str; };
              variant = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
              };
            };
          }
        );
        default = [
          {
            layout = "us";
            variant = "intl";
          }
          { layout = "es"; }
        ];
        description = "Keyboard layouts for plasma-manager";
      };

      override = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether plasma-manager should override existing Plasma config on every boot.";
        example = false;
      };

      defaultTerminal = lib.mkOption {
        type = lib.types.enum [
          "none"
          "alacritty"
          "ghostty"
        ];
        default = "none";
        description = ''
          Default terminal emulator. Used for the TERMINAL session variable,
          Plasma's default terminal (kdeglobals) and the panel launcher.
          Set to "none" to leave all of these unset.
        '';
        example = "ghostty";
      };
    };

    config = {
      home.sessionVariables = lib.optionalAttrs (config.plasma-manager.defaultTerminal != "none") {
        TERMINAL = config.plasma-manager.defaultTerminal;
      };
      programs.plasma = {
        enable = true;
        overrideConfig = config.plasma-manager.override;

        session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";

        panels = [
          {
            location = "top";
            screen = "all";

            height = 32;
            floating = true;
            lengthMode = "fill";
            widgets = [
              {
                # App menu
                kickoff = {
                  sortAlphabetically = true;
                  icon = "nix-snowflake-white";
                };
              }
              {
                iconTasks = {
                  launchers = [
                    "applications:org.kde.dolphin.desktop"
                    "applications:librewolf.desktop"
                  ]
                  ++ lib.optionals (config.plasma-manager.defaultTerminal != "none") [
                    (
                      if config.plasma-manager.defaultTerminal == "ghostty" then
                        "applications:com.mitchellh.ghostty.desktop"
                      else
                        "applications:Alacritty.desktop"
                    )
                  ]
                  ++ [
                    "applications:dev.zed.Zed.desktop"
                    "applications:md.obsidian.Obsidian.desktop"
                  ];
                };
              }
              "org.kde.plasma.panelspacer"
              "org.kde.plasma.digitalclock"
              "org.kde.plasma.panelspacer"
              {
                systemTray.items = {
                  shown = [
                    "org.kde.plasma.volume"
                    "org.kde.plasma.bluetooth"
                    "org.kde.plasma.networkmanagement"
                    "org.kde.plasma.battery"
                  ];
                  hidden = [
                    "org.kde.plasma.clipboard"
                    "org.kde.plasma.brightness"
                  ];
                };
              }
            ];
            hiding = "none";
          }
        ];

        #
        # Some mid-level settings:
        #
        shortcuts = {
          ksmserver = {
            "Lock Session" = [
              "Screensaver"
              "Meta+Ctrl+Alt+L"
            ];
          };

          kwin = {
            "Expose" = "Meta+,";
            "Window Maximize" = "Meta+F";
            "Window Fullscreen" = "Meta+Shift+F";
            "Window Minimize" = "Meta+M";
            "Switch Window Down" = "Meta+J";
            "Switch Window Left" = "Meta+H";
            "Switch Window Right" = "Meta+L";
            "Switch Window Up" = "Meta+K";
          };
        };

        input.keyboard = {
          numlockOnStartup = "on";

          layouts = config.plasma-manager.layouts;
        };

        #
        # Some low-level settings:
        #
        configFile = {
          "baloofilerc"."Basic Settings"."Indexing-Enabled" = false;
          "kwinrc" = {
            "org.kde.kdecoration2"."ButtonsOnLeft" = "SF";
          };
          kdeglobals.General = {
            BrowserApplication = "librewolf.desktop";
            TextEditor = "dev.zed.Zed.desktop";
          }
          // lib.optionalAttrs (config.plasma-manager.defaultTerminal != "none") {
            TerminalApplication =
              if config.plasma-manager.defaultTerminal == "ghostty" then "ghostty" else "alacritty";
            TerminalService =
              if config.plasma-manager.defaultTerminal == "ghostty" then
                "com.mitchellh.ghostty.desktop"
              else
                "Alacritty.desktop";
          };
        };
      };
    };
  };
}
