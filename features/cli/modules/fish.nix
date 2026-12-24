{
  flake.modules.homeManager.fish = {lib, ...}: {
    programs.fish = {
      enable = lib.mkDefault true;
    };
  };
}
