{
  config,
  lib,
  ...
}: {
  imports = [
    # Choose your theme here:
    ../../themes/nixy.nix
  ];

  config.var = {
    hostname = "jack";
    username = "user";
    configDirectory = "/home/" + config.var.username + "/.config/nixos"; # The path of the nixos configuration directory

    keyboardLayout = "fr";

    timeZone = "Europe/Paris";
    defaultLocale = "en_US.UTF-8";
    extraLocale = "fr_FR.UTF-8";

    git = {
      username = "User";
      email = "user@example.com";
    };

    autoUpgrade = false;
    autoGarbageCollector = true;

    domain = "example.com";
    tunnelId = "a1dfa315-7fc3-4a65-8c02-8387932c35c3";
    networkInterface = "enp3s0";
  };

  # Let this here
  options = {
    var = lib.mkOption {
      type = lib.types.attrs;
      default = {};
    };
  };
}
