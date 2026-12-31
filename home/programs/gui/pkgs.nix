{
  pkgs,
  config,
  lib,
  ...
}: {
  home.packages = with pkgs; [
    mpv # Video player
    obsidian # Note taking app
    gimp # Image editor
    onlyoffice-desktopeditors # Office suite
    blanket # Listen to different sounds
    signal-desktop # Messaging app
    ticktick # Todo app

    # Backup
    gnome-text-editor

    # Added applications
    loupe # Image viewer
    papers # PDF viewer
    pear-desktop # YouTube Music client
    bitwarden-desktop # Password manager
    file-roller # Archive manager
    localsend # File transfer
    mission-center # Task manager
  ];

  home.persistence."/persist" = lib.mkIf (config.var.impermanenceEnabled or false) {
    directories = [
      ".config/ticktick"
      ".config/Signal"
      ".config/obsidian"
    ];
  };
}
