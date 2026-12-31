# Sesh is a smart terminal session manager that helps you create and manage tmux sessions using zoxide.
{
  config,
  ...
}: {
  programs.sesh = {
    enable = true;
    enableAlias = false;
    enableTmuxIntegration = true;
    tmuxKey = "T";
    icons = true;

    settings = {
      sort_order = ["tmux" "config" "zoxide"];

      session = [
        {
          name = "nixos-config";
          path = "${config.home.homeDirectory}/.config/nixos-config";
        }
        {
          name = "notes";
          path = "${config.home.homeDirectory}/Notes";
        }
        {
          name = "cyber";
          path = "${config.home.homeDirectory}/Cyber";
        }
        {
          name = "projects";
          path = "${config.home.homeDirectory}/Projects";
        }
      ];
    };
  };
}
