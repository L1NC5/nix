{inputs, ...}: {
  flake.modules.homeManager.cli = {
    config,
    lib,
    ...
  }: let
    inherit (config) cli;
    bundleDefault = lib.mkOverride 900;
  in {
    imports = with inputs.self.modules.homeManager; [
      atuin
      bat
      delta
      direnv
      eza
      fastfetch
      lazygit
      tmux
      yazi
      zellij
      zoxide
      zsh
    ];

    options.cli = {
      shell = {
        enable = lib.mkEnableOption "shell management" // {default = true;};
        enabledShells = lib.mkOption {
          type = lib.types.listOf (lib.types.enum ["bash" "fish" "zsh"]);
          default = ["zsh"];
          description = "Shells to configure";
        };
      };

      fileManager.enable = lib.mkEnableOption "File manager" // {default = true;};
      gitTools.enable = lib.mkEnableOption "Git tools" // {default = true;};
      history.enable = lib.mkEnableOption "Advanced history" // {default = true;};
      navigation.enable = lib.mkEnableOption "Advanced navigation" // {default = true;};

      multiplexer = lib.mkOption {
        type = lib.types.enum ["none" "tmux" "zellij"];
        default = "tmux";
        description = "Terminal multiplexer to enable";
      };

      bat.enable = lib.mkEnableOption "Bat" // {default = true;};
      direnv.enable = lib.mkEnableOption "Direnv" // {default = true;};
      fastfetch.enable = lib.mkEnableOption "Fastfetch" // {default = true;};
    };

    config.home.shell = {
      enableBashIntegration = bundleDefault (cli.shell.enable && lib.elem "bash" cli.shell.enabledShells);
      enableFishIntegration = bundleDefault (cli.shell.enable && lib.elem "fish" cli.shell.enabledShells);
      enableZshIntegration = bundleDefault (cli.shell.enable && lib.elem "zsh" cli.shell.enabledShells);
    };

    config.programs = {
      # Shells
      bash.enable = bundleDefault (cli.shell.enable && lib.elem "bash" cli.shell.enabledShells);
      fish.enable = bundleDefault (cli.shell.enable && lib.elem "fish" cli.shell.enabledShells);
      zsh.enable = bundleDefault (cli.shell.enable && lib.elem "zsh" cli.shell.enabledShells);

      # File manager
      yazi.enable = bundleDefault cli.fileManager.enable;

      # Git tools
      delta.enable = bundleDefault cli.gitTools.enable;
      lazygit.enable = bundleDefault cli.gitTools.enable;

      # History
      atuin.enable = bundleDefault cli.history.enable;

      # Multiplexer
      tmux.enable = bundleDefault (cli.multiplexer == "tmux");
      zellij.enable = bundleDefault (cli.multiplexer == "zellij");

      # Navigation
      eza.enable = bundleDefault cli.navigation.enable;
      zoxide.enable = bundleDefault cli.navigation.enable;

      # Singles
      bat.enable = bundleDefault cli.bat.enable;
      direnv.enable = bundleDefault cli.direnv.enable;
      fastfetch.enable = bundleDefault cli.fastfetch.enable;
    };
  };
}
