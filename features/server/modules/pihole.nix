{...}: {
  flake.modules.nixos.pihole = {config, lib, ...}: let
    lanAddress = "192.168.0.69";
    tailscaleAddress = "100.83.253.42";

    stripScheme = name:
      lib.removePrefix "http://" (lib.removePrefix "https://" name);

    # Every nixflix Caddy vhost under gonf.io gets a local DNS record. Pi-hole
    # has localise-queries enabled, so each client receives the address on its
    # own subnet: LAN clients get the LAN IP, Tailscale clients get the
    # Tailscale IP, and the host itself resolves services via loopback.
    gonfHosts = lib.unique (
      lib.filter (name: lib.hasSuffix ".gonf.io" name)
      (map stripScheme (builtins.attrNames config.services.caddy.virtualHosts))
    );

    dnsHosts = lib.concatMap (host: [
      "127.0.0.1 ${host}"
      "${lanAddress} ${host}"
      "${tailscaleAddress} ${host}"
    ]) gonfHosts;
  in {
    # Pi-hole replaces systemd-resolved; both cannot bind port 53.
    services.resolved.enable = false;

    networking.nameservers = ["127.0.0.1"];
    networking.resolvconf.useLocalResolver = true;

    services.pihole-ftl = {
      enable = true;
      openFirewallDNS = true;

      settings = {
        dns = {
          upstreams = ["1.1.1.1" "1.0.0.1"];

          # LOCAL only accepts clients on a directly connected subnet, but
          # tailscale0 has a /32 address, so it rejects tailnet clients.
          # Access is limited by the host firewall and by not forwarding
          # DNS (TCP/UDP 53) on the router.
          listeningMode = "ALL";

          # Return the address matching the receiving interface/subnet.
          localise = true;
          hosts = dnsHosts;
        };
      };
    };

    # Make sure the host has a working resolver before services do lookups.
    systemd.services.pihole-ftl = {
      wantedBy = ["nss-lookup.target"];
      before = ["nss-lookup.target"];
    };
  };
}
