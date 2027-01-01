{inputs, ...}: {
  flake.modules.nixos.system-server = {
    imports = with inputs.self.modules.nixos; [
      system-core
      tailscale
      streaming
      pihole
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

      # Keep the host resolver on the local Pi-hole instead of letting
      # Tailscale replace /etc/resolv.conf with MagicDNS.
      tailscale.extraSetFlags = ["--accept-dns=false"];
    };

    environment.enableAllTerminfo = true;
    networking.firewall.enable = true;
  };
}
