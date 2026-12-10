{
  flake.modules.homeManager.atuin = {...}: {
    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
