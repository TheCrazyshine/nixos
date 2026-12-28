{ self, inputs, ... }: {
  flake.nixosConfigurations.beluga = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      belugaConfiguration
      system-server
      caddy
      tranquil-pds
    ];
  };
}
