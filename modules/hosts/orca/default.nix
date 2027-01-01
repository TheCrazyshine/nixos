{ self, inputs, ... }: {
  flake.nixosConfigurations.orca = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      orcaConfiguration
      system-server
      caddy-edge
      tangled-edge
      gatus
      beszel-agent
    ];
  };
}
