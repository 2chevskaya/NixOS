{ ... }:
{
  users.users.ananasik = {
    isNormalUser = true;
    description = "ananasik";
    extraGroups = [
      "networkmanager"
      "wheel"
      "ydotool"
      "audio"
      "video"
    ];
  };
}
