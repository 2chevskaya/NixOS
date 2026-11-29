{ ... }:
{
  programs.gtklock = {
    enable = true;
    config.main = {
      time-format = "%H:%M";
      date-format = "%A, %d %B";
      idle-hide = true;
      start-hidden = true;
    };

    style = ''
      #clock-label {
        opacity: 1.0;
        color: #ffffff;
        font-family: "JetBrains Mono", monospace;
        font-size: 50px;
        font-weight: bold;
      }

      #unlock-button {
        opacity: 0;
        min-width: 0;
        min-height: 0;
        padding: 0;
        margin: 0;
      }

      label {
        color: #ffffff;
        font-family: "JetBrains Mono", monospace;
        font-size: 10px;
      }

      entry placeholder {
        color: #ffffff;
      }

      entry {
        background-color: #000000;
        border: 2px solid #0000ff;
        border-radius: 8px;
        color: #ffffff;
        caret-color: #0000ff;
        font-family: "JetBrains Mono", monospace;
        font-size: 10px;
      }
    '';
  };
}
