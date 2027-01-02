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

    # Git Mirror
    my.git-mirror.repos = {
      nixos = {
        from = "https://tangled.org/did:plc:3md6wll6lwvne3qqjy5b5gvb";
        to = "git@github.com:TheCrazyshine/nixos.git";
      };
      solar-transmutation = {
        from = "dolphinlikes.men@seal.dolphinlikes.men:did:plc:mxvsw6viva5pcnboojtbvnrq";
        to = "git@github.com:TheCrazyshine/solar-transmutation.git";
      };
      project-zero-sum = {
        from = "dolphinlikes.men@seal.dolphinlikes.men:did:plc:zlj4lcskswekogoe6ixlp56r";
        to = "git@github.com:Broken-Fin-Studio/project-zero-sum.git";
      };

    };
  };
}