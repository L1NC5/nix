{
  flake.modules.homeManager.delta = {lib, ...}: {
    programs = {
      delta = {
        enable = lib.mkDefault true;
        enableGitIntegration = true;
        options = {
          syntax-theme = "zenburn";
          dark = true;
        };
      };
      lazygit = {
        settings.git.diffRenderers = [
          {
            command = "delta --dark --paging=never";
          }
        ];
      };
    };
  };
}
