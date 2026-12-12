{ ... }:
{
  services.keyd = {
    enable = true;

    keyboards.default = {
      ids = [ "*" ];

      settings = {
        alt = {
          h = "left";
          j = "down";
          k = "up";
          l = "right";
          b = "backspace";
          d = "delete";
        };

        "alt+shift" = {
          h = "C-left";
          j = "home";
          k = "end";
          l = "C-right";
          b = "A-backspace";
          ";" = "C-delete";
        };
        "alt+ctrl" = {
          ";" = "delete";
        };
      };
    };
  };
}
