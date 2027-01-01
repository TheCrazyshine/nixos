{ lib, ... }: {
  flake.nixosModules.gatus = { config, ... }: {
    options.my.gatus = {
      subdomain = lib.mkOption {
        type = lib.types.str;
        default = "porpoise";
      };

      port = lib.mkOption {
        type = lib.types.port;
        default = 8086;
      };
    };

    config =
      let
        subdomain = config.my.gatus.subdomain;
        port = config.my.gatus.port;
      in
      {
        services.gatus = {
          enable = true;
          settings = {
            web.port = port;
            storage = {
              type = "sqlite";
              path = "/var/lib/gatus/data.db";
            };
            endpoints = [
              {
                name = "Puffer (TranquilPDS)";
                url = "https://puffer.dolphinlikes.men";
                interval = "2m";
                conditions = [ "[STATUS] == 200" ];
              }
              {
                name = "Seal (Tangled Knot)";
                url = "https://seal.dolphinlikes.men";
                interval = "2m";
                conditions = [ "[STATUS] == 200" ];
              }
              {
                name = "Dugong (Tangled Spindle)";
                url = "https://dugong.dolphinlikes.men";
                interval = "2m";
                conditions = [ "[STATUS] == 200" ];
              }
            ];
          };
        };

        my.caddy-edge.proxies.${subdomain} = "127.0.0.1:${toString port}";
      };
  };
}
