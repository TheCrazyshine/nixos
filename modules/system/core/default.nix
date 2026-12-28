{ self, ... }: {
  flake.nixosModules.core = { ... }: {
    imports = with self.nixosModules; [
      user
      locale
      nix
      ssh
      firewall
      sops
      rebuild
    ];

    system.stateVersion = "26.11";
  };
}