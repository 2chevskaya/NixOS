{ pkgs, shoji-bar-2, ... }:
{
  environment.systemPackages = with pkgs; [
    # shell
    zsh
    bash
    zsh-powerlevel10k
    meslo-lgs-nf
    fastfetch
    hyfetch

    # appearance
    stow
    shoji-bar-2

    # programming
    git
    git-lfs
    git-filter-repo
    kitty
    cmake
    gnumake
    ninja
    clang_22
    llvmPackages_22.clang-tools
    boost
    helix
    yazi
    tree
    include-what-you-use
    ripgrep
    cloc
    cmake-language-server
    bash-language-server
    typescript-language-server
    yaml-language-server
    marksman
    python3
    nixd
    nixfmt

    # media
    kdePackages.dolphin
    mpc
    mpd
    mpv
    imv
    flameshot
    grim
    slurp
    gimp
    ncmpcpp
    ffmpeg
    mat2
    libreoffice
    glslviewer

    # network
    firefox
    tor
    tor-browser
    xray
    yt-dlp
    wget
    curl
    telegram-desktop
    discord-ptb
    bandwhich

    # system
    networkmanager
    util-linux
    cliphist
    imagemagick
    pavucontrol
    killall
    brightnessctl
    bluez
    bluez-tools
    wl-clipboard
    htop
    btop
    eza
    libnotify
    libsecret

    # common
    ponysay
    termdown
    cmatrix
    toilet
    ags
    ydotool
    swaybg
    mpvpaper
    corrupter
    zip
    unzip
    parted

    (wrapOBS {
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-vaapi
        input-overlay
      ];
    })

    (writeShellScriptBin "lock-screen" ''
      set -euo pipefail

      if ${pkgs.procps}/bin/pgrep -f "swaybg" --quiet; then
        TMPBG=$(${pkgs.coreutils-full}/bin/mktemp --suffix=.png)
        ${pkgs.grim}/bin/grim -l 0 "$TMPBG"
        ${pkgs.corrupter}/bin/corrupter "$TMPBG" "$TMPBG"
        ${pkgs.gtklock}/bin/gtklock --background "$TMPBG"
        ${pkgs.coreutils-full}/bin/rm -f "$TMPBG"
      else
        ${pkgs.gtklock}/bin/gtklock --background "$HOME/Pictures/wallpapers/lena-bad-end.png"
      fi
    '')
  ];
}
