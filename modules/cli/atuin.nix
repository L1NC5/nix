{
  flake.modules.homeManager.atuin = {
    config,
    lib,
    ...
  }: {
    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
      flags = ["--disable-up-arrow"];
      settings = {
        filter_mode = "global";
        filter_mode_shell_up_key_binding = "directory";
      };
    };
    programs.zsh = lib.mkIf config.programs.atuin.enableZshIntegration {
      initContent = lib.mkAfter ''
        bindkey '^p' atuin-up-search
      '';
    };
  };
}
