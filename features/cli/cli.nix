{inputs, ...}: let
  helpers = import ../../helpers {inherit inputs;};
  inherit (helpers) nixLib mkEnable;

  shellEnabled = cfg: shell:
    cfg.shell.enable && nixLib.elem shell cfg.shell.enabledShells;
in
  helpers.mkBundle {
    inherit inputs;
    name = "cli";
    description = "CLI tools bundle";

    options = {
      shell = {
        enable = mkEnable "shell management";
        enabledShells = nixLib.mkOption {
          type = nixLib.types.listOf (nixLib.types.enum ["bash" "fish" "zsh"]);
          default = ["zsh"];
          description = "Shells to configure";
        };
      };

      fileManager.enable = mkEnable "File manager";
      gitTools.enable = mkEnable "Git tools";
      history.enable = mkEnable "Advanced history";
      navigation.enable = mkEnable "Advanced navigation";

      multiplexer.enable = mkEnable "Terminal multiplexer";

      bat.enable = mkEnable "Bat";
      direnv.enable = mkEnable "Direnv";
      fastfetch.enable = mkEnable "Fastfetch";
      ghostty.enable = mkEnable "Ghostty";
      # Disabled by default: enable explicitly with `cli.kitty.enable = true`.
      kitty.enable = nixLib.mkEnableOption "Kitty";
      # Disabled by default: enable explicitly with `cli.opencode.enable = true`.
      opencode.enable = nixLib.mkEnableOption "OpenCode";
    };

    classes.homeManager = {
      modules = ./modules;

      enable = {config, ...}: let
        cfg = config.cli;
      in {
        bash = shellEnabled cfg "bash";
        fish = shellEnabled cfg "fish";
        zsh = shellEnabled cfg "zsh";

        yazi = cfg.fileManager.enable;

        delta = cfg.gitTools.enable;
        lazygit = cfg.gitTools.enable;

        atuin = cfg.history.enable;

        tmux = cfg.multiplexer.enable;

        eza = cfg.navigation.enable;
        zoxide = cfg.navigation.enable;

        bat = cfg.bat.enable;
        direnv = cfg.direnv.enable;
        fastfetch = cfg.fastfetch.enable;
        ghostty = cfg.ghostty.enable;
        kitty = cfg.kitty.enable;
        opencode = cfg.opencode.enable;
      };
    };
  }
