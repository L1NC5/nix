{
  flake.modules.homeManager.delta = { ... }: {
    programs = {
      delta = {
        enable = true;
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
