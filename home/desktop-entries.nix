{ ... }:

{
  xdg.desktopEntries = {
    "Music.happy" = {
      name = "Music: happy";
      exec = "es-happy";
      icon = "Miku";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };

    "Music.sad" = {
      name = "Music: sad";
      exec = "es-sad";
      icon = "Lena";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };

    "Music.kish.hard" = {
      name = "Music: kish: hard";
      exec = "kish-rock";
      icon = "gorshock";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };

    "Music.background.rain+forest-maiden" = {
      name = "Music: rain: + forest maiden";
      exec = "rain-background-2";
      icon = "RainBackground";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };

    "Music.background.rain" = {
      name = "Music: rain";
      exec = "rain-background";
      icon = "RainBackground";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };

    "Music.kish.lyrics" = {
      name = "Music: kish: lyrics";
      exec = "kish-lyrics";
      icon = "gorshock";
      categories = [ "AudioVideo" "Player" ];
      terminal = false;
      type = "Application";
    };
  };
}
