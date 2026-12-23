{ config, ... }:
{
  xdg.desktopEntries =
    let
      music = "${config.home.homeDirectory}/Music";
      playlists = "${music}/playlists";
    in
    {
      "Music.happy" = {
        name = "Music: happy";
        exec = "play-music ${playlists}/happy.pl";
        icon = "Miku";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };

      "Music.sad" = {
        name = "Music: sad";
        exec = "play-music ${playlists}/sad.pl";
        icon = "Lena";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };

      "Music.background.rain+forest-maiden" = {
        name = "Music: rain: + forest maiden";
        exec = "play-music ${music}/background/Forest-Maiden-and-Rain.2.mp3";
        icon = "RainBackground";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };

      "Music.background.rain" = {
        name = "Music: rain";
        exec = "play-music ${music}/background/Forest-Rain.mp3";
        icon = "RainBackground";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };

      "Music.kish.lyrics" = {
        name = "Music: kish: lyrics";
        exec = "play-music ${playlists}/kish-lyrics.pl";
        icon = "gorshock";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };

      "Music.kish.rock" = {
        name = "Music: kish: rock";
        exec = "play-music ${playlists}/kish-rock.pl";
        icon = "gorshock";
        categories = [
          "AudioVideo"
          "Player"
        ];
        terminal = false;
        type = "Application";
      };
    };
}
