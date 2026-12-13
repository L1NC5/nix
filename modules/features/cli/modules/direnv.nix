{
  flake.modules.homeManager.direnv = {lib, ...}: {
    programs = {
      direnv = {
        enable = lib.mkDefault true;
        enableZshIntegration = true;
        nix-direnv.enable = true;
        silent = true;
      };
    };
  };
}
