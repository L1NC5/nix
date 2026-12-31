{inputs, ...}: let
  helpers = import ../../helpers {inherit inputs;};
  inherit (helpers) mkEnable;
in
  helpers.mkBundle {
    inherit inputs;
    name = "server";
    description = "Server services bundle";

    options = {
      sabnzbd.enable = mkEnable "SABnzbd Usenet downloader";
    };

    classes.nixos = {
      modules = ./modules;

      enable = {config, ...}: let
        cfg = config.server;
      in {
        sabnzbd = cfg.sabnzbd.enable;
      };
    };
  }
