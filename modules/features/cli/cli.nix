{inputs, ...}: {
  flake.modules.homeManager.cli = {
    imports = with inputs.self.modules.homeManager; [
      bat
      direnv
      eza
      fastfetch
      tmux
      yazi
      zoxide
      zsh
    ];
  };
}
