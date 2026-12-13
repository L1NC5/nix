{
  flake.modules.homeManager.atuin = {
    config,
    lib,
    ...
  }: let
    cfg = config.programs.atuin;
  in {
    programs = {
      atuin = {
        enable = lib.mkDefault true;
        flags = ["--disable-up-arrow"];
        settings = {
          filter_mode = "global";
          filter_mode_shell_up_key_binding = "directory";
        };
      };

      zsh.initContent = lib.mkIf (cfg.enable && cfg.enableZshIntegration) (
        lib.mkAfter ''
          bindkey '^p' atuin-up-search
        ''
      );

      fish.interactiveShellInit = lib.mkIf (cfg.enable && cfg.enableFishIntegration) (
        lib.mkAfter ''
          bind \cp _atuin_bind_up
        ''
      );
    };
  };
}
