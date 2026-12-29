{
  config,
  pkgs,
  lib,
  inputs,
  ...
}: {
  imports = [
    ./hardware.nix
    ../shared
    ../../modules/nixos/boot.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/surface.nix
    inputs.nixos-hardware.nixosModules.microsoft-surface-common
  ];

  networking.hostName = "surface-book-2";

  hardware.surface.enable = true;
  hardware.microsoft-surface.kernelVersion = "longterm";

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 3;
  boot.loader.efi.canTouchEfiVariables = true;
  
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  users.mutableUsers = lib.mkForce true;

  system.stateVersion = "24.11";
}
