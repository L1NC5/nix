{
  flake.modules.homeManager.yazi = {
    pkgs,
    lib,
    ...
  }: {
    programs.yazi = {
      enable = lib.mkDefault true;
      shellWrapperName = "y";

      settings = {
        opener = {
          play = [
            {
              run = ''${lib.getExe pkgs.mpv} %s'';
              orphan = true;
              desc = "Play with MPV";
            }
          ];
        };

        open = {
          rules = [
            {
              mime = "video/*";
              use = ["play" "reveal"];
            }
            {
              mime = "audio/*";
              use = ["play" "reveal"];
            }
          ];
        };
      };
    };
  };
}
