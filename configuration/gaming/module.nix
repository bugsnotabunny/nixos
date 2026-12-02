{
  lib,
  config,
  pkgs,
  ...
}:
{
  options = with lib; {
    doGaming = mkEnableOption { };
  };

  config = lib.mkIf (config.doGaming) {
    environment.systemPackages = with pkgs; [
      lutris
      mangohud
      vulkan-loader
      vulkan-tools
      winetricks
    ];

    hardware.xpadneo.enable = true;
    boot.extraModprobeConfig = ''
      options bluetooth disable_ertm=Y
    '';

    services.tailscale.enable = true;

    programs.gamemode.enable = true;

    programs.gamescope = {
      enable = true;
      capSysNice = false;
    };

    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };
  };
}
