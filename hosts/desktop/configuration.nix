{config, ...}: {
  imports = [
    # System related configuration
    ../../nixos/audio.nix
    ../../nixos/bluetooth.nix
    ../../nixos/fonts.nix
    ../../nixos/home-manager.nix
    ../../nixos/nix.nix
    ../../nixos/systemd-boot.nix
    ../../nixos/tuigreet.nix
    ../../nixos/users.nix
    ../../nixos/utils.nix
    ../../nixos/hardening.nix
    ../../nixos/hyprland.nix
    ../../nixos/steam.nix
    ../../nixos/ollama.nix
    ../../nixos/tailscale.nix
    ../../nixos/syncthing.nix
    ../../home/programs/gui/helium/system.nix

    ./secrets
    ./persistence.nix
    ./hardware-configuration.nix
    ./variables.nix
  ];

  home-manager.users."${config.var.username}" = import ./home.nix;

  zramSwap.enable = true;

  users.users.${config.var.username}.hashedPasswordFile = config.sops.secrets.hashed-password.path;

  # Don't touch this
  system.stateVersion = "26.05";
}
