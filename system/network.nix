{ ... }:
{
  networking.hostName = "2chevskaya";
  networking.networkmanager.enable = true;

  # vpn
  services.v2raya.enable = true;

  # tor
  services.tor = {
    enable = true;
    client.enable = true;
    openFirewall = true;
  };
}
