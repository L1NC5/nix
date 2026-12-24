{inputs}: let
  nixLib = inputs.nixpkgs.lib;
  mkEnable = description: nixLib.mkEnableOption description // {default = true;};
in {
  inherit nixLib mkEnable;
  mkBundle = import ./mk-bundle.nix {inherit nixLib mkEnable;};
}
