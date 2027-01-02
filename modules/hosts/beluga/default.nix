{ self, inputs, ... }: {
  flake.nixosConfigurations.beluga = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      belugaConfiguration
      system-server
      caddy-internal
      tranquil-pds
      tangled-knot
      tangled-spindle
      beszel-hub
      beszel-agent
      git-mirror
    ];
  };
}
