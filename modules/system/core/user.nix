{
  self,
  moduleWithSystem,
  lib,
  ...
}:
let
  common = moduleWithSystem (
    { self', ... }: { config, ... }: {
      options.my.user.name = lib.mkOption {
        type = lib.types.str;
        default = "andrej";
      };

      config.users.users.${config.my.user.name} = {
        shell = self'.packages.zsh;
      };
    }
  );
in
{
  flake.nixosModules.user = { config, ... }: {
    imports = [ common ];

    options.my.user.description = lib.mkOption {
      type = lib.types.str;
      default = "Andrej Matsyuk";
    };

    config = {
      sops.secrets.user-password = {
        sopsFile = "${self}/secrets/user.yaml";
        neededForUsers = true;
      };

      users = {
        mutableUsers = false;

        users.${config.my.user.name} = {
          isNormalUser = true;
          hashedPasswordFile = config.sops.secrets.user-password.path;
          description = config.my.user.description;
          extraGroups = [
            "root"
            "wheel"
          ];
          openssh.authorizedKeys.keys = [
            # Windows Desktop
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKISy2wMKb43N1ltQHyX3ucLuGoRnwiig0o/i85PSz3k Windows Desktop"

            # Windows Laptop
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwC32+UjcHFSgVtFCinds+0S5M/v0/sY5vX6mWctYBr Windows Laptop"

            # Dahlia (Windows)
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAII/phV2FxL1+joEwPGphAjbdEYBW1P8SVMMG/SLA0Miw Dahlia"
          ];
        };
      };
    };
  };
}
