{
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      services = {
        pipewire = {
          enable = true;
          alsa = {
            enable = true;
            support32Bit = true;
          };
          pulse.enable = true;
        };

        pulseaudio.enable = false;
      };

      security.rtkit.enable = true;

      environment.systemPackages = with pkgs; [
        pavucontrol
        pamixer
      ];
    };
}
