{
  pkgs,
  ...
}: {
  programs.tmux = {
    enable = true;
    plugins = with pkgs; [tmuxPlugins.resurrect];
    terminal = "tmux-256color";
    historyLimit = 50000;
    keyMode = "vi";
    mouse = true;
    newSession = true;
    extraConfig = ''
      set -g base-index 1
      setw -g pane-base-index 1
      set -g renumber-windows on
      set -s escape-time 0
      set -g focus-events on
      set -g set-clipboard on
    '';
  };
}
