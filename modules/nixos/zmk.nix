{ config, ... }: {
  flake.modules.nixos.zmk =
    {
      pkgs,
      ...
    }:
    {
      users.users.${config.user.username} = {
        packages = with pkgs; [
          zmk-studio
        ];

        extraGroups = [
          "dialout"
          "uucp"
        ];
      };
    };
}
