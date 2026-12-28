{ self, ... }: {
  flake.nixosModules.belugaConfiguration = {pkgs, config, ... }: {
    imports = [ ./_hardware-configuration.nix ];

    networking.hostName = "beluga";
    my.domain = "dolphinlikes.men";
    my.trustedProxies = [
      "127.0.0.1"
      "::1"
    ];

    # Setup SOPS to point to the actual file
    sops.defaultSopsFile = "${self}/secrets/beluga.yaml";

   # Configure Caddy
    my.caddy.acmeEmail = "matsyukandrej@gmail.com";

    my.caddy-edge.onDemand = {
      ask = "https://puffer.dolphinlikes.men/.well-known/caddy/ask";
      proxies = {
        "*.puffer" = "localhost:3000";
      };
    };
  };
}