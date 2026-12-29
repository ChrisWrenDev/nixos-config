{
  config,
  lib,
  pkgs,
  ...
}: let
  isWSL = config._module.args.isWSL or false;
  inputs = config._module.args.inputs or {};
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  isLinux = pkgs.stdenv.hostPlatform.isLinux;

  # For our MANPAGER env var
  # https://github.com/sharkdp/bat/issues/1145
  manpager = pkgs.writeShellScriptBin "manpager" (
    if isDarwin
    then ''
      sh -c 'col -bx | bat -l man -p'
    ''
    else ''
      cat "$1" | col -bx | bat --language man --style plain
    ''
  );
in {
  imports = [
    ../../modules/home-manager/theme
  ];

  home.stateVersion = "24.11";

  # xdg.enable = true;

  #---------------------------------------------------------------------
  # Packages
  #---------------------------------------------------------------------

  # Packages I always want installed. Most packages I install using
  # per-project flakes sourced with direnv and nix-shell, so this is
  # not a huge list.
  home.packages =
    [
      pkgs.asciinema
      pkgs.bat
      pkgs.eza
      pkgs.fd
      pkgs.fzf
      pkgs.gh
      pkgs.htop
      pkgs.bottom
      pkgs.jq
      pkgs.ripgrep
      pkgs.tree
      pkgs.watch
      pkgs.opencode

      pkgs.zigpkgs."0.13.0"

      # Node is required for Copilot.vim
      pkgs.nodejs
    ]
    ++ (lib.optionals isDarwin [
      # This is automatically setup on Linux
      pkgs.cachix
    ])
    ++ (lib.optionals isLinux [
      pkgs.chromium
      pkgs.valgrind
      pkgs.zathura
      pkgs.xfce4-terminal
    ]);

  #---------------------------------------------------------------------
  # Env vars and dotfiles
  #---------------------------------------------------------------------

  home.sessionVariables = {
    LANG = "en_GB.UTF-8";
    LC_CTYPE = "en_GB.UTF-8";
    LC_ALL = "en_GB.UTF-8";
    EDITOR = "nvim";
    PAGER = "less -FirSwX";
    MANPAGER = "${manpager}/bin/manpager";
  };

  #---------------------------------------------------------------------
  # Programs
  #---------------------------------------------------------------------

  programs.gpg.enable = !isDarwin;

  programs.direnv = {
    enable = true;

    config = {
      whitelist = {
        prefix = [
          "$HOME/code/go/src/github.com/chriswrendev"
        ];

        exact = ["$HOME/.envrc"];
      };
    };
  };

  services.gpg-agent = {
    enable = isLinux;
    pinentry.package = pkgs.pinentry-tty;

    # cache the keys forever so we don't get asked for a password
    defaultCacheTtl = 31536000;
    maxCacheTtl = 31536000;
  };

  # Make cursor not tiny on HiDPI screens
  home.pointerCursor = lib.mkIf isLinux {
    enable = true;
    name = "Vanilla-DMZ";
    package = pkgs.vanilla-dmz;
    size = 128;
    x11.enable = true;
  };
}
