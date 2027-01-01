{inputs, ...}: {
  flake.modules.homeManager.cli = {
    imports = with inputs.self.modules.homeManager; [
      atuin
      bat
      delta
      direnv
      eza
      fastfetch
      ghostty
      lazygit
      ssh
      tmux
      yazi
      zoxide
      zsh
    ];
  };

  flake.modules.homeManager.cli-minimal = {
    imports = with inputs.self.modules.homeManager; [
      atuin
      bat
      delta
      eza
      fastfetch
      lazygit
      ssh
      zoxide
      zsh
    ];
  };
}
