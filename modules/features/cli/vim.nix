{...}: {
  flake.nixosModules.vim = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      vim
    ];
  };
}