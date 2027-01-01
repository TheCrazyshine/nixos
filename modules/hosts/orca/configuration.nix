{ ... }:
let
  beluga = "100.121.4.11";
in
{
  flake.nixosModules.orcaConfiguration = { pkgs, config, ... }: {
    imports = [ ./_hardware-configuration.nix ];

    networking.hostName = "orca";
    my.domain = "dolphinlikes.men";

    # Configure Caddy
    my.caddy.acmeEmail = "matsyukandrej@gmail.com";

    my.caddy-edge.proxies = {
      puffer = "beluga:80";
      seal = "beluga:80";
      dugong = "beluga:80";
    };

    my.caddy-edge.onDemand = {
      ask = "https://puffer.dolphinlikes.men/.well-known/caddy/ask";
      proxies = {
        "*.puffer" = "beluga:80";
      };
    };

    # Configure Mount Options
    fileSystems = {
      "/".options = [ "compress=zstd" ];
      "/home".options = [ "compress=zstd" ];
      "/nix".options = [
        "compress=zstd"
        "noatime"
      ];
      "/swap".options = [ "noatime" ];
    };

    swapDevices = [ { device = "/swap/swapfile"; size = 4096; } ];
    
  };
}
