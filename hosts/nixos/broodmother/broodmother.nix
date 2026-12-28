{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.broodmother = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = with self.modules.nixos; [
      # Global modules
      system-laptop
      # Host specific modules
      hardware-alchemist
      host-broodmother
      # Home Manager
      home-base
      l1nc5
    ];
  };

  flake.modules.nixos.host-alchemist = {...}: {
    networking.hostName = "broodmother";
    networking.networkmanager.enable = true;
    time.timeZone = "Europe/Rome";
    i18n.defaultLocale = "en_US.UTF-8";
    nixpkgs.config.allowUnfree = true;
    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    nix.settings = {
      trusted-users = ["root" "l1nc5"];
    };
  };
}
