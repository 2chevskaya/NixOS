{ ... }:
{
  time.timeZone = "Europe/Moscow";
  services.timesyncd.enable = false;
  services.chrony.enable = true;
}
