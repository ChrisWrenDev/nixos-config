# Fonts configuration for NixOS
{pkgs, ...}: {
  fonts = {
    packages = with pkgs; [
      rubik
      dejavu_fonts
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

    enableDefaultPackages = false;
  };
}
