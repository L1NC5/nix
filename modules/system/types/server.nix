{inputs, ...}: {
  flake.modules.nixos.system-server = {pkgs, ...}: {
    imports = with inputs.self.modules.nixos; [
      system-core
    ];

    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "prohibit-password";
      };
    };

    networking.firewall.enable = true;
    services.resolved.enable = true;
  };
}
