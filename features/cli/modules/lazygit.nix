{
  flake.modules.homeManager.lazygit = {
    config,
    lib,
    ...
  }: {
    programs.lazygit = {
      enable = lib.mkDefault true;
      settings.git.diffRenderers = lib.mkIf config.programs.delta.enable [
        {
          command = "delta --dark --paging=never";
        }
      ];
    };
  };
}
