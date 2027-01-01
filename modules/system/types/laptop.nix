{inputs, ...}: {
  flake.modules.nixos.system-laptop = {pkgs, ...}: {
    imports = with inputs.self.modules.nixos; [
      system-core

      # Hardware
      bluetooth
      graphics
      keyd
      laptop-lid
      power-management

      # Services
      plymouth
      gnome-keyring
      pipewire
      tailscale
      sddm

      # Desktop
      niri
    ];
    # Print
    services = {
      printing = {
        enable = true;
        drivers = [
          pkgs.hplipWithPlugin
        ];
      };

      udisks2.enable = true;
      gvfs.enable = true;
    };

    environment.systemPackages = with pkgs; [
      udiskie
      libnotify # Fornisce notify-send usata da udiskie
    ];
  };
}
