{
  inputs,
  self,
  ...
}: {
  flake.nixosConfigurations.broodmother = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs self;};
    modules = with self.modules.nixos; [
      system-server
      host-broodmother
    ];
  };

  flake.deploy.nodes.broodmother = {
    hostname = "192.168.0.69";
    sshUser = "root";
    profiles.system = {
      user = "root";
      path = inputs.deploy-rs.lib.x86_64-linux.activate.nixos self.nixosConfigurations.broodmother;
    };
    magicRollback = true;
    autoRollback = true;
  };

  flake.modules.nixos.host-broodmother = {pkgs, ...}: let
    sshKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH95oGkrUxE8tF6EZ/CuuXcKMvPezEWf4xf4mrbjWFlC barbieri.federico96@gmail.com";
  in {
    imports = with inputs.self.modules.nixos; [
      hardware-broodmother
      disko-broodmother
      sops
      inputs.disko.nixosModules.disko
    ];

    networking.hostName = "broodmother";
    sops.defaultSopsFile = "${self}/secrets/broodmother.yaml";
    networking.useNetworkd = true;
    networking.useDHCP = false;

    networking.interfaces.enp14s0.ipv4.addresses = [
      {
        address = "192.168.0.69";
        prefixLength = 24;
      }
    ];

    networking.defaultGateway = {
      address = "192.168.0.1";
      interface = "enp14s0";
    };

    systemd.network.networks."40-enp14s0".dns = ["1.1.1.1" "1.0.0.1"];

    time.timeZone = "Europe/Rome";
    i18n.defaultLocale = "en_US.UTF-8";
    nixpkgs.config.allowUnfree = true;

    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    users.users.arachnia = {
      isNormalUser = true;
      uid = 1000;
      description = "arachnia";
      shell = pkgs.zsh;
      openssh.authorizedKeys.keys = [sshKey];
    };

    users.users.root.openssh.authorizedKeys.keys = [sshKey];

    programs.zsh.enable = true;

    system.stateVersion = "26.11";
  };
}
