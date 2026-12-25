{...}: {
  flake.modules.homeManager.zed = {pkgs, ...}: {
    home.packages = [pkgs.ibm-plex];
    programs.zed-editor = {
      enable = true;
      extraPackages = with pkgs; [
        nil
        nixd
        nixfmt
      ];
      mutableUserSettings = true;
      userSettings = {
        ui_font_family = "Recursive Sans Linear Static";
        buffer_font_family = "Recursive Mono Linear Static";
        terminal = {
          font_family = "IBM Plex Mono";
        };
      };
    };
  };
}
