{
  flake.modules.homeManager.zoxide = {lib, ...}: {
    programs = {
      zoxide = {
        enable = lib.mkDefault true;
        enableZshIntegration = true;
      };
      zsh = {
        shellAliases = {
          cd = "z";
        };
      };
    };
  };
}
