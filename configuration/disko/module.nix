{ config, lib, ... }: {
  options = with lib; {
    useZfs = mkEnableOption "the ZFS disko layout (btrfs layout when disabled)";

    rootDevice = mkOption {
      type = types.str;
      description = "Root disk device for the disko layout, e.g. /dev/disk/by-id/...";
    };

    storageDevices = mkOption {
      type = types.listOf types.str;
      default = [ ];
      description = "Extra disk devices added to the ZFS pool";
    };
  };

  config = lib.mkMerge [
    (lib.mkIf config.useZfs (
      import ./zfs.nixexpr {
        inherit (config) rootDevice storageDevices;
      }
    ))
    (lib.mkIf (!config.useZfs) (
      import ./btrfs.nixexpr {
        inherit (config) rootDevice;
      }
    ))
  ];
}
