{
  perSystem = {pkgs, ...}: {
    formatter = pkgs.writeShellApplication {
      name = "nix-fmt-wrapper";
      runtimeInputs = with pkgs; [
        editorconfig-checker
        alejandra
      ];
      text = ''
        echo '[INFO] formatting nix files'
        alejandra .
        echo '[INFO] validating'
        editorconfig-checker
        echo '[INFO] done'
      '';
    };
  };
}
