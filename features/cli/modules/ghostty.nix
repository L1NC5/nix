{
  flake.modules.homeManager.ghostty = {lib, ...}: {
    programs.ghostty = {
      enable = lib.mkDefault true;
      enableZshIntegration = true;
      installVimSyntax = true;
      settings = {
        background-opacity = "0.9";
        background-blur = true;
        font-family = "Rec Mono Linear";
        theme = "Zenbones Dark";
      };
    };
  };
}
