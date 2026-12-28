{...}:{
  flake.nixosModules.cloudflared = {config,...}:{
    sops.secrets.cloudflared-creds = {};
    services.cloudflared = {
      enable = true;
      tunnels = {
        "473f2b9e-39c7-483e-bc69-2100560534e2" = {
          credentialsFile = "${config.sops.secrets.cloudflared-creds.path}";
          default = "http_status:404";
        };
      };
    };
  };
}