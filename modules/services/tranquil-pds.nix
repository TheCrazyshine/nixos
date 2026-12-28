{ lib, ... }: {
  flake.nixosModules.tranquil-pds = { config, ... }: {
    options.my.tranquil-pds = {
      subdomain = lib.mkOption {
        type = lib.types.str;
        default = "puffer";
      };
      email = {
        address-name = lib.mkOption {
          type = lib.types.str;
          default = "noreply";
        };
        display-name = lib.mkOption {
          type = lib.types.str;
          default = "Dolphin Person";
        };
      };
    };

    config =
      let
        subdomain = config.my.tranquil-pds.subdomain;
        domain = config.my.domain;
        email-address-name = config.my.tranquil-pds.email.address-name;
        email-display-name = config.my.tranquil-pds.email.display-name;
      in
      {
        sops.secrets.tranquil-pds-jwt-secret = { };
        sops.secrets.tranquil-pds-dpop-secret = { };
        sops.secrets.tranquil-pds-master-key = { };
        sops.secrets.tranquil-pds-discord-bot-token = { };
        sops.secrets.tranquil-pds-smtp-password = { };

        sops.templates.tranquil-pds.content = ''
          JWT_SECRET="${config.sops.placeholder.tranquil-pds-jwt-secret}"
          DPOP_SECRET="${config.sops.placeholder.tranquil-pds-dpop-secret}"
          MASTER_KEY="${config.sops.placeholder.tranquil-pds-master-key}"
          DISCORD_BOT_TOKEN=${config.sops.placeholder.tranquil-pds-discord-bot-token}
          MAIL_SMARTHOST_USERNAME="resend"
          MAIL_SMARTHOST_PASSWORD="${config.sops.placeholder.tranquil-pds-smtp-password}"
        '';

        services.tranquil-pds = {
          enable = true;
          database.createLocally = true;
          settings = {
            server.hostname = "${subdomain}.${domain}";
            email = {
              from_address = "${email-address-name}@${domain}";
              from_name = email-display-name;
              smarthost = {
                host = "smtp.resend.com";
                port = 587;
              };
            };
          };
          environmentFiles = [ config.sops.templates.tranquil-pds.path ];
        };

        # Reverse proxy setup
        my.proxy.${subdomain}.port = config.services.tranquil-pds.settings.server.port;
        my.caddy-edge.onDemand = {
          ask = "https://${subdomain}.${domain}/.well-known/caddy/ask";
          proxies = {
            "*.${subdomain}" = "localhost:${toString config.services.tranquil-pds.settings.server.port}";
          };
        };
      };
  };
}
