{ moduleWithSystem, inputs, ... }:
{
  perSystem = { pkgs, lib, ... }: {
    packages.starship = inputs.wrappers.wrappers.starship.wrap {
      inherit pkgs;
      settings = lib.importTOML ./starship.toml;
    };
  };

  flake.nixosModules.starship = moduleWithSystem (
    { self', ... }:
    { pkgs, ... }:
    {
      environment.systemPackages = [ self'.packages.starship ];
      programs.zsh.interactiveShellInit = ''
        eval "$(starship init zsh)"
      '';
    }
  );
}
