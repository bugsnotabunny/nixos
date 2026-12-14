{ inputs, pkgs, ... }:
{
  useZfs = false;
  rootDevice = "/dev/disk/by-id/nvme-WD_PC_SN5000S_SDEQNSJ-512G-1002_260438806682";
  cpuArch = "x86-64-v3";
  gpu.manufacturer = "intel";
  doGaming = false;
  batteries.enable = true;
  username = "banan";

  boot.kernelPackages = pkgs.linuxPackages;

  time.timeZone = "Europe/Moscow";
  networking.hostId = "8425e349";

  boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = 80;

  security.pki.certificateFiles = [
    (pkgs.fetchurl {
      url = "https://gu-st.ru/content/downloads/Russian_Trusted_Root_CA.cer";
      sha256 = "sha256-k2pD/qbo5SW8wPgazZw9IbT8S5torOp5BtaYAFr8ZQQ=";
    })
    (pkgs.fetchurl {
      url = "https://gu-st.ru/content/downloads/Russian_Trusted_Sub_CA.cer";
      sha256 = "sha256-8K5YnzZ3TynvNkj3mEsI1C/M5vH/7rYjbXc9rrJ0TqY=";
    })
    (pkgs.fetchurl {
      url = "https://gu-st.ru/content/downloads/Russian_Trusted_Sub_CA_2024.cer";
      sha256 = "sha256-b52CnI5nEkRPzjYkZY2HiGcoScXVt7U/2c9+g+rEGT4=";
    })
  ];

  environment.systemPackages = with pkgs; [
    firefox-bin
    custom.postlink
    inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.omp
  ];
}
