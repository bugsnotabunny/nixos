{ lib, ... }:
let
  port = 5054;
in
{

  services.ncro = {
    enable = false;
    inherit port;
    openFirewall = true;
    settings = {
      server = {
        listen = "localhost:${toString port}";
        read_timeout = "5s";
        write_timeout = "5s";
      };
      upstreams = [
        {
          url = "https://cache.nixos.org";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }
        {
          url = "https://cache.nixos-cuda.org";
          priority = 100;
          public_key = "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=";
        }
        {
          url = "https://cache.flox.dev";
          priority = 100;
          public_key = "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs=";
        }
        {
          url = "https://cache.lantian.pub/lantian";
          priority = 100;
          public_key = "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=";
        }
        {
          url = "https://nix-community.cachix.org";
          priority = 100;
          public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
        }
        {
          url = "https://cache.numtide.com";
          priority = 100;
          public_key = "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=";
        }
      ];
      logging.timestamps = false;
    };
  };

  # # Point Nix at the proxy. By default the module appends every configured
  # # upstream public_key/public_keys, plus the fallback_cache public keys when
  # # fallback is enabled, to nix.settings.trusted-public-keys; set
  # # services.ncro.addUpstreamPublicKeys = false to manage those keys yourself.
  # # NOTE: ncro needs to be the *only* substituter if you wish to benefit
  # # from its capabilities fully. If there are other substituters in your
  # # list, or if you don't mkForce this option, ncro will perform less
  # # efficiently.
  # nix.settings.substituters = lib.mkForce [ "http://localhost:${toString port}" ];
}
