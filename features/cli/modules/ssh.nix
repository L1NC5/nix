{lib, ...}: let
  mkBroodmotherSsh = hostName: {
    HostName = hostName;
    User = "arachnia";
    IdentityFile = "~/.ssh/id_ed25519";
    IdentitiesOnly = true;
    ControlMaster = "auto";
    ControlPersist = "10m";
    ServerAliveInterval = 30;
  };
in {
  flake.modules.homeManager.ssh = {
    programs.ssh = {
      enable = lib.mkDefault true;
      enableDefaultConfig = false;
      settings = {
        broodmother = mkBroodmotherSsh "broodmother.tail241743.ts.net";
        broodmother-lan = mkBroodmotherSsh "192.168.0.69";
      };
    };
  };
}
