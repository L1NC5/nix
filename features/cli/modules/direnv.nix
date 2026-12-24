{
  flake.modules.homeManager.direnv = {lib, ...}: {
    programs = {
      direnv = {
        enable = lib.mkDefault true;
        nix-direnv.enable = true;
        silent = true;
      };
    };
  };
}
