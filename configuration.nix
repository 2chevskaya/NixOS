{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./system/packages.nix
    ./system/shell.nix
    ./system/keyboard-layouts.nix
    ./system/binds.nix
    ./system/allow-experimental-features.nix
    ./system/bluetooth.nix
    ./system/other-linux-distros-compatibility.nix
    ./system/time.nix
    ./system/audio.nix
    ./system/fonts.nix
    ./system/locales.nix
    ./system/boot.nix
    ./system/i-hate-communism-btw.nix
    ./system/startup-manager.nix
    ./system/screen-lock.nix
    ./system/power.nix
    ./system/system.nix
    ./system/users.nix
    ./system/pam.nix
    ./system/passwords.nix
    ./system/network.nix
    ./system/swap-memory.nix
    ./system/common.nix
    ./system/default-apps.nix
    ./system/common.nix
  ];
 }
