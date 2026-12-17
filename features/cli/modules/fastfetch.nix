{
  flake.modules.homeManager.fastfetch = {lib, ...}: {
    programs.fastfetch = {
      enable = lib.mkDefault true;
      settings = {
        modules = [
          "title"
          "separator"
          "os"
          "host"
          "kernel"
          "uptime"
          "shell"
          "display"
          "de"
          "wm"
          "terminal"
          "cpu"
          "gpu"
          "memory"
          "break"
          "colors"
        ];
      };
    };
  };
}
