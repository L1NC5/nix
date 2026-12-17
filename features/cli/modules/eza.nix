{
  flake.modules.homeManager.eza = {lib, ...}: {
    programs = {
      eza = {
        enable = lib.mkDefault true;
        icons = "always";
        theme = "rose-pine";
        extraOptions = [
          "--group-directories-first"
          "--header"
        ];
        enableZshIntegration = true;
      };
    };
  };
}
