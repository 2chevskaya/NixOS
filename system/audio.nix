{ inputs, ... }:
{
  imports = [
    inputs.kwybars.nixosModules.default
  ];

  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  programs.kwybars.enable = true;
}
