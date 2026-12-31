{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    # Mostly system related configuration
    ../../nixos/audio.nix
    ../../nixos/bluetooth.nix
    ../../nixos/fonts.nix
    ../../nixos/home-manager.nix
    ../../nixos/nix.nix
    ../../nixos/systemd-boot.nix
    ../../nixos/tuigreet.nix
    # ../../nixos/autologin.nix # Expects a LUKS root password; this laptop uses unencrypted ext4, so use tuigreet
    ../../nixos/users.nix
    ../../nixos/utils.nix
    ../../nixos/hyprland.nix
    ../../nixos/steam.nix
    ../../nixos/tailscale.nix
    ../../nixos/syncthing.nix
    ../../home/programs/gui/helium/system.nix

    # Host-specific extras from the template (disabled until adapted to this laptop):
    # ./wireguard.nix    # Autoconnects a full-tunnel VPN to the template author's server using sops keys
    # ./persistence.nix  # impermanence: disabled (var.impermanenceEnabled = false, ext4 root)
    # ./usbguard.nix     # HP laptop USB rules with implicitPolicyTarget="block" disconnects Surface keyboard/touchpad
    # ./disko.nix        # Destructive disk layout for the template machine; never enable on this install
    ./secrets

    # You should let those lines as is
    ./hardware-configuration.nix
    ./variables.nix
  ];

  home-manager.users."${config.var.username}" = import ./home.nix;

  # kbd console keymap is "uk" (unlike XKB/Hyprland "gb"); otherwise loadkeys fails at boot
  console.keyMap = lib.mkForce "uk";

  # Offer only the UWSM-managed Hyprland session so graphical-session.target and `uwsm app` bindings work
  services.greetd.settings.default_session.command = lib.mkForce (let
    c = config.lib.stylix.colors;
    sessionDir = pkgs.runCommand "wayland-sessions-uwsm" {} ''
      mkdir -p $out
      ln -s ${config.programs.hyprland.package}/share/wayland-sessions/hyprland-uwsm.desktop $out/hyprland-uwsm.desktop
    '';
    theme = lib.concatStringsSep ";" [
      "border=#${c.base0D}"
      "text=#${c.base05}"
      "prompt=#${c.base0D}"
      "action=#${c.base0C}"
      "button=#${c.base0D}"
      "container=#${c.base00}"
      "input=#${c.base02}"
    ];
  in "${pkgs.writeShellScript "tuigreet-uwsm" ''
    exec ${pkgs.tuigreet}/bin/tuigreet \
      --time \
      --time-format '%H:%M  %A %d %B' \
      --sessions ${sessionDir} \
      --asterisks \
      --greeting 'Welcome' \
      --container-padding 2 \
      --theme '${theme}' \
      --power-shutdown 'systemctl poweroff' \
      --power-reboot 'systemctl reboot'
  ''}");

  users.users.${config.var.username} = {
    hashedPassword = "$6$epwox8wAJ/.OETm7$nB0m6xAFy7ebklXNXya1N2bc4xxhfB3YRdc2o/JlHyd0qVGWJMyQ7Y/wexY21GYfGxh6WPMO4OoiKrPcrI1jp/"; # Same password as your previous config
    extraGroups = ["surface-control"];
  };

  # NVIDIA GTX 1060 (Pascal): proprietary kernel modules (no GSP -> open = false), PRIME render offload via Intel i915
  services.xserver.videoDrivers = ["nvidia"];
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    prime = {
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:2:0:0";
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };
  };

  # Microsoft Surface Book 2 support (kernel is provided by nixos-hardware microsoft-surface-common)
  hardware.microsoft-surface.kernelVersion = "longterm";
  boot.kernelParams = ["mem_sleep_default=deep"];

  # Touchscreen & stylus (Intel Precise Touch & Stylus userspace daemon)
  services.iptsd = {
    enable = true;
    config = {
      Touchscreen = {
        DisableOnPalm = true;
        DisableOnStylus = true;
      };
    };
  };

  # Performance modes, battery limits and detach control
  users.groups.surface-control = {};
  environment.systemPackages = with pkgs; [
    surface-control
    libwacom-surface
  ];
  services.udev.packages = with pkgs; [
    iptsd
    surface-control
  ];

  # Don't touch this
  system.stateVersion = "26.05";
}
