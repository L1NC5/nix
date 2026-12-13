{
  flake.modules.homeManager.zsh = {lib, pkgs, ...}: {
    programs.zsh = {
      enable = lib.mkDefault true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      initContent = ''
        fpath+=(${pkgs.pure-prompt}/share/zsh/site-functions)
        autoload -Uz promptinit && promptinit
        prompt pure
      '';
    };
  };
}
