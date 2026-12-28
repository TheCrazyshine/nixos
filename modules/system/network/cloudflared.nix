{...}:{
  flake.nixosModules.cloudflared = {config,pkgs,...}:{
    environment.systemPackages = with pkgs; [cloudflared];
    sops.secrets.cloudflared-creds = {};
    services.cloudflared = {
      enable = true;
      tunnels = {
        "fcf08a62-af7c-4267-88a2-c482990a6c75" = {
          credentialsFile = "${config.sops.secrets.cloudflared-creds.path}";
          default = "http_status:404";
          ingress = {
            "dolphinlikes.men" = "https://localhost:443";
            "puffer.dolphinlikes.men" = "https://localhost:443";
            "*.puffer.dolphinlikes.men" = "https://localhost:443";
            "seal.dolphinlikes.men" = "https://localhost:443";
          };
        };
      };
    };
  };
}