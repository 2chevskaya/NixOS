{ ... }:
{
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "shoji_wm --tty";
        user = "ananasik";
      };
    };
  };
}
