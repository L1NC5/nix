{...}: {
  flake.modules.nixos.sabnzbd = {config, lib, ...}: {
    services.sabnzbd = {
      enable = lib.mkDefault true;
      allowConfigWrite = true;
      settings.misc = {
        complete_dir = "/srv/nzbs";
        download_dir = "/var/lib/sabnzbd/incomplete";
      };
    };

    systemd.tmpfiles.rules = lib.mkIf config.services.sabnzbd.enable [
      "d /srv/nzbs 0750 sabnzbd sabnzbd -"
    ];
  };
}
