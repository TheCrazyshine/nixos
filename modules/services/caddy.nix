{
  self,
  moduleWithSystem,
  lib,
  ...
}:
{
  flake.nixosModules.caddy = moduleWithSystem (
    { pkgs, ... }: { config, ... }: {
      options.my = {
        caddy.acmeEmail = lib.mkOption { type = lib.types.str; };
        proxy = lib.mkOption {
          default = { };
          type = lib.types.attrsOf (
            lib.types.submodule (
              { name, ... }: {
                options = {
                  subdomain = lib.mkOption {
                    type = lib.types.str;
                    default = name;
                  };
                  port = lib.mkOption { type = lib.types.port; };
                  public = lib.mkOption {
                    type = lib.types.bool;
                    default = true;
                  };
                };
              }
            )
          );
        };
      };

      config = {
        services.caddy = {
          enable = true;
          email = config.my.caddy.acmeEmail;
          package = pkgs.caddy.withPlugins {
            plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
            hash = "sha256-i43rOra4tvTQJzl9Zw+yQTLYwt37XxJWzsU9YG9Jev8=";
          };
          environmentFile = config.sops.secrets."caddy-env".path;
          globalConfig = lib.mkIf (config.my.trustedProxies != [ ]) ''
            servers { trusted_proxies static ${lib.concatStringsSep " " config.my.trustedProxies} }
            	'';

          virtualHosts = lib.mkMerge (
            lib.mapAttrsToList (
              _: svc:
              let
                subdomain = svc.subdomain;
                domain = config.my.domain;
                upstream = "reverse_proxy 127.0.0.1:${toString svc.port}";
              in
              {
                "${subdomain}.${domain}".extraConfig = ''
                  tls { dns cloudflare {env.CF_API_TOKEN} }
                  ${upstream}
                '';
              }
              // lib.optionalAttrs svc.public {
                "http://${subdomain}.${domain}".extraConfig = upstream;
              }
            ) config.my.proxy
          );
        };

        sops.secrets."caddy-env" = { };
        networking.firewall.allowedTCPPorts = [ 80 443 ];
      };
    }
  );
}
