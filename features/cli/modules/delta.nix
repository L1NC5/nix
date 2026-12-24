{
  flake.modules.homeManager.delta = {lib, ...}: {
    programs.delta = {
      enable = lib.mkDefault true;
      enableGitIntegration = true;
      options = {
        syntax-theme = "zenburn";
        dark = true;
      };
    };
  };
}
