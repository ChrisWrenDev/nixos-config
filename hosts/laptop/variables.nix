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
    hostname = "h-laptop";
    username = "chriswrendev";
    configDirectory = "/home/" + config.var.username + "/.config/nixos-config"; # The path of the nixos configuration directory

    keyboardLayout = "gb";

    timeZone = "Europe/London";
    defaultLocale = "en_GB.UTF-8";
    extraLocale = "en_GB.UTF-8";

    git = {
      username = "Chris Wren";
      email = "chriswrendeveloper@gmail.com";
    };

    autoUpgrade = false;
    autoGarbageCollector = true;
    impermanenceEnabled = false;
  };

  # DON'T TOUCH THIS
  options = {
    var = lib.mkOption {
      type = lib.types.attrs;
      default = {};
    };
  };
}
