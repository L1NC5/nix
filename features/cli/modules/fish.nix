{
  flake.modules.homeManager.fish = {lib, pkgs, ...}: {
    programs.fish = {
      enable = lib.mkDefault true;
    };
  };
}
