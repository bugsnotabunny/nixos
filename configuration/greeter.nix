{
  pkgs,
  lib,
  ...
}:
{
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = lib.concatStringsSep " " [
          "${pkgs.tuigreet}/bin/tuigreet"
          "--asterisks"
          "--time"
          "--user-menu"
          "--remember"
          "--remember-session"
          "--sessions ${pkgs.niri}/share/wayland-sessions"
        ];
        user = "greeter";
      };
    };
  };
}
