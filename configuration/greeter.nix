{ pkgs, config, ... }: {
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = ''
          ${pkgs.unstable.tuigreet}/bin/tuigreet \
                      --asterisks \
                      --time \
                      --user-menu \
                      --remember \
                      --remember-session \
                      --sessions ${config.programs.niri.package}/share/wayland-sessions'';
        user = "greeter";
      };
    };
  };
}
