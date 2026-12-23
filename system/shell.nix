{ pkgs, ... }:
{
  # shell
  environment.pathsToLink = [ "/share/zsh" ];
  environment.shells = [ pkgs.zsh ];
  users.defaultUserShell = pkgs.zsh;

  # session variables 
  environment.sessionVariables = {
    EDITOR = "hx";
    VISUAL = "hx";
    SUDO_EDITOR = "shx";

    # fix bug with stopping the video playing
    # in full screen mode in firefox
    MOZ_ENABLE_WAYLAND = "0";
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableBashCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    histSize = 10000;
    histFile = "$HOME/.zsh_history";
    setOptions = [ "HIST_IGNORE_ALL_DUPS" ];

    ohMyZsh = {
      enable = true;
      plugins = [ "git" ];
    };

    shellAliases = {
      ls = "ls -a --color=auto";
      cp = "cp -i";
      mv = "mv -i";
      rmb = "rm -rf build";
      cdb = "cd build";
      hpe = "echo $?";
      fih = "history | rg";
      changed-files = "gst --short | awk '{$1 = \"\"; print $0}'";
      changed-files-inline = "changed-files | tr \"\n\" \"\" ";
      get-sources-from-build = "find .. -path \"../build\" -prune -o \\( -name \"*.cpp\" -o -name \"*.hpp\" -o -name \"*.cppm\" -o -name \"*.c\" -o -name \"*.h\" \\) -print | tr \"\n\" \" \"";
      format-from-build = "clang-format-23 -i $(get-sources-from-build)";
      z = "yazi";
      e = "eza -a";
      ff = "fastfetch --logo nixos_old";
      pony-is-watching-you = "ponysay --pony rainbowdash \"че зыришь, глаза пузыришь\"";
      shx = "sudo -E hx --config \"$HOME/.config/helix/config.toml\"";
      reload-shojiwm = "ydotool key 125:1 42:1 19:1 19:0 42:0 125:0";
      tree="tree -I \".git\"";
      rebuild = "sudo nixos-rebuild switch --flake \"/etc/nixos#ananasik\"";
      test-rebuild = "sudo nixos-rebuild test --flake \"/etc/nixos#ananasik\"";
      flake-update = "sudo nix flake update";
      s = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 1; mpc stop; systemctl suspend; lock-screen";
      reboot="mpc stop; wpctl set-mute @DEFAULT_AUDIO_SINK@ 1; reboot";
      cbc = "wl-copy";
      cbp = "wl-paste";
    };
  
    promptInit = ''
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      if [[ -r "''${XDG_CACHE_HOME:-''$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
        source "''${XDG_CACHE_HOME:-''$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
      fi
    '';
  };
}
