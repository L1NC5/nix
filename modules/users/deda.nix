{inputs, ...}: {
  flake.modules.homeManager.deda = {pkgs, ...}: {
    imports = with inputs.self.modules.homeManager; [
      atuin
      bat
      delta
      eza
      fastfetch
      lazygit
      nh
      scribe
      zsh
      zoxide
    ];

    home = {
      username = "deda";
      homeDirectory = "/home/deda";
      packages = with pkgs; [
        home-manager
        nixd
        ripgrep
        jq
        fzf
        nodejs
      ];
      stateVersion = "26.05";
    };

    programs = {
      git = {
        enable = true;
        settings = {
          user = {
            name = "Federico Barbieri";
            email = "federico.barbieri@deda.com";
          };
        };
      };
      zsh = {
        profileExtra = ''
          if [ -f "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
            . "$HOME/.nix-profile/etc/profile.d/nix.sh"
          fi
        '';
      };
    };

    nix = {
      package = pkgs.nix;
      settings = {
        experimental-features = [
          "flakes"
          "nix-command"
        ];
      };
    };
  };
}
