{
  flake.modules.homeManager.zoxide = {lib, ...}: {
    programs = {
      zoxide = {
        enable = lib.mkDefault true;
      };
      zsh = {
        shellAliases = {
          cd = "z";
        };
      };
    };
  };
}
