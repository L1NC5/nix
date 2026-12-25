{
  flake.modules.homeManager.ghostty = {lib, pkgs, ...}: {
    home.packages = [pkgs.ibm-plex];
    programs.ghostty = {
      enable = lib.mkDefault true;
      installVimSyntax = true;
      settings = {
        background-opacity = "0.9";
        background-blur = true;
        font-family = "IBM Plex Mono";
        theme = "Zenbones Dark";
      };
    };
  };
}
