{
  flake.modules.homeManager.nh = {lib, ...}: {
    programs = {
      nh = {
        enable = lib.mkDefault true;
      };
    };
  };
}
