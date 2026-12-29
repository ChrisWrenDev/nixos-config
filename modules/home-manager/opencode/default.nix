{
  config,
  lib,
  pkgs,
  ...
}: {
  options.programs.opencode-custom = {
    enable = lib.mkEnableOption "OpenCode";
  };

  config = lib.mkIf config.programs.opencode-custom.enable {
    home.packages = [pkgs.opencode];
    xdg.configFile."opencode/opencode.json".source = ./opencode.json;
  };
}
