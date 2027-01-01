{ self, ... }: {
  flake.nixosModules.belugaConfiguration = {pkgs, config, ... }: {
    imports = [ ./_hardware-configuration.nix ];

    networking.hostName = "beluga";
    my.domain = "dolphinlikes.men";
    my.trustedProxies = [
      "100.121.4.11"
      "100.104.150.67"
      "127.0.0.1"
      "::1"
    ];

    # Setup SOPS to point to the actual file
    sops.defaultSopsFile = "${self}/secrets/beluga.yaml";

    # Configure Caddy
    my.caddy.acmeEmail = "matsyukandrej@gmail.com";

    # Setup Tangled Knot
    my.tangled.spindle.owner-did = "did:plc:sajfkkdoabwjojtcmlxoyd5a";
  };
}