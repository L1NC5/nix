{...}: {
  flake.modules.nixos.sabnzbd = {
    config,
    lib,
    ...
  }: {
    services.sabnzbd = {
      enable = lib.mkDefault true;
      allowConfigWrite = true;
      settings = {
        misc = {
          complete_dir = "/srv/nzbs";
          download_dir = "/var/lib/sabnzbd/incomplete";
        };

        servers."news.easynews.com" = {
          name = "news.easynews.com";
          displayname = "news.easynews.com";
          host = "news.easynews.com";
          port = 563;
          connections = 30;
          ssl = true;
          ssl_verify = "strict";
          username = "@sabnzbd_easynews_username@";
          password = "@sabnzbd_easynews_password@";
        };
      };

      secretValues = {
        "@sabnzbd_easynews_username@" = config.sops.secrets.sabnzbd_easynews_username.path;
        "@sabnzbd_easynews_password@" = config.sops.secrets.sabnzbd_easynews_password.path;
      };
    };

    sops.secrets = {
      sabnzbd_easynews_username = {
        key = "services/sabnzbd/easynews/username";
        owner = config.services.sabnzbd.user;
        group = config.services.sabnzbd.group;
        mode = "0400";
      };
      sabnzbd_easynews_password = {
        key = "services/sabnzbd/easynews/password";
        owner = config.services.sabnzbd.user;
        group = config.services.sabnzbd.group;
        mode = "0400";
      };
    };

    systemd.tmpfiles.rules = lib.mkIf config.services.sabnzbd.enable [
      "d /srv/nzbs 0750 sabnzbd sabnzbd -"
    ];
  };
}
