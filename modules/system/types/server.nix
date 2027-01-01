{inputs, ...}: {
  flake.modules.nixos.system-server = {
    imports = with inputs.self.modules.nixos; [
      system-core
      tailscale
      streaming
    ];

    services = {
      openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          PasswordAuthentication = false;
          KbdInteractiveAuthentication = false;
          PermitRootLogin = "prohibit-password";
        };
      };
      resolved.enable = true;
    };

    environment.enableAllTerminfo = true;
    networking.firewall.enable = true;
  };
}
