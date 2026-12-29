{ self, ... }: {
  flake.nixosModules.cli.imports = with self.nixosModules; [
    zsh
    vim
    git
    fastfetch
    starship
    nixowos
  ];
}