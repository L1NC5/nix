{
  flake.modules.homeManager.opencode = {
    config,
    lib,
    pkgs,
    ...
  }: {
    programs.opencode = {
      enable = lib.mkDefault true;
      enableMcpIntegration = true;
    };

    programs.mcp = lib.mkIf config.programs.opencode.enable {
      enable = true;
      servers = {
        nixos = {
          command = lib.getExe pkgs.mcp-nixos;
        };
      };
    };
  };
}
