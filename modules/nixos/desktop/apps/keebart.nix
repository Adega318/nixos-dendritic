{ inputs, ... }:
{
  flake.modules.nixos.keebart = {
    imports = [
      inputs.keebart.nixosModules.default
    ];

    programs.keebart-studio = {
      enable = true;
    };
  };
}
