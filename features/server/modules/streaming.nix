{inputs, ...}: {
  flake.modules.nixos.streaming = {
    config,
    lib,
    ...
  }: {
    imports = [inputs.nixflix.nixosModules.default];

    sops.secrets = {
      "sonarr/api_key" = {};
      "sonarr/password" = {};
      "radarr/api_key" = {};
      "radarr/password" = {};
      # "lidarr/api_key" = {};
      # "lidarr/password" = {};
      "prowlarr/api_key" = {};
      "prowlarr/password" = {};
      "indexer-api-keys/NinjaCentral" = {};
      "jellyfin/api_key" = {};
      "jellyfin/ilGonfio" = {};
      "seerr/api_key" = {};
      # "wireguard/conf" = {};
      "sabnzbd/api_key" = {};
      "sabnzbd/nzb_key" = {};
      "sabnzbd/username" = {};
      "sabnzbd/password" = {};
      "usenet/easynews/username" = {};
      "usenet/easynews/password" = {};
    };

    # SABnzbd needs unrar, which is unfree
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["unrar"];

    # Caddy (the nixflix reverse proxy) listens on 0.0.0.0:80; the service
    # backends stay on 127.0.0.1. Do not port-forward 80 on the router until
    # the public ingress with Authelia/allowlists is in place.
    networking.firewall.allowedTCPPorts = [80];

    nixflix = {
      enable = lib.mkDefault true;
      mediaDir = "/data/media";
      stateDir = "/data/.state";
      mediaUsers = ["melpomene"];

      theme = {
        enable = true;
        name = "catppuccin-mocha";
      };

      caddy = {
        enable = true;
        domain = "ilgonf.io";
        addHostsEntries = true;
      };

      postgres.enable = true;

      sonarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."sonarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."sonarr/password".path;
        };
      };

      radarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."radarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."radarr/password".path;
        };
      };

      recyclarr = {
        enable = true;
        cleanupUnmanagedProfiles.enable = true;
      };

      # lidarr = {
      #   enable = true;
      #   config = {
      #     apiKey._secret = config.sops.secrets."lidarr/api_key".path;
      #     hostConfig.password._secret = config.sops.secrets."lidarr/password".path;
      #   };
      # };

      prowlarr = {
        enable = true;
        config = {
          apiKey._secret = config.sops.secrets."prowlarr/api_key".path;
          hostConfig.password._secret = config.sops.secrets."prowlarr/password".path;
          indexers = [
            {
              name = "NinjaCentral";
              apiKey._secret = config.sops.secrets."indexer-api-keys/NinjaCentral".path;
            }
          ];
        };
      };

      usenetClients.sabnzbd = {
        enable = true;

        settings = {
          misc = {
            api_key._secret = config.sops.secrets."sabnzbd/api_key".path;
            nzb_key._secret = config.sops.secrets."sabnzbd/nzb_key".path;
            username._secret = config.sops.secrets."sabnzbd/username".path;
            password._secret = config.sops.secrets."sabnzbd/password".path;
          };

          servers = [
            {
              name = "EasyNews";
              host = "news.easynews.com";
              port = 563;
              username._secret = config.sops.secrets."usenet/easynews/username".path;
              password._secret = config.sops.secrets."usenet/easynews/password".path;
              connections = 20;
              ssl = true;
              priority = 0;
              retention = 6000;
            }
          ];
        };
      };

      jellyfin = {
        enable = true;
        apiKey._secret = config.sops.secrets."jellyfin/api_key".path;
        users = {
          admin = {
            mutable = false;
            policy.isAdministrator = true;
            password._secret = config.sops.secrets."jellyfin/ilGonfio".path;
          };
        };

        # Radarr/Sonarr's Jellyfin notifications route through Jellyfin's
        # filesystem monitor, so it must be active for imports to show up.
        libraries = {
          Movies.enableRealtimeMonitor = true;
          Shows.enableRealtimeMonitor = true;
        };
      };

      seerr = {
        enable = true;
        apiKey._secret = config.sops.secrets."seerr/api_key".path;
      };

      # navidrome = {
      #   enable = true;
      #   users = {
      #     "Alice" = {
      #       # name displayed in the UI
      #       userName = "alice"; # username used to login
      #       isAdmin = true;
      #       password._secret = config.sops.secrets."navidrome/password".path;
      #     };
      #   };
      #   settings = {
      #     MusicFolder = "/data/media/music";
      #   };
      # };

      # pinchflat = {
      #   enable = true;
      #   secretsFile = config.sops.secrets."pinchflat/env".path;
      # };

      # vpn = {
      #   enable = true;
      #   wgConfFile = config.sops.secrets."wireguard/conf".path;
      #   allowedIngress = ["192.168.1.0/24"];
      # };
    };
  };
}
