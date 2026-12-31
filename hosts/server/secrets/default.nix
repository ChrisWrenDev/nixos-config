{pkgs, config, ...}: let
  username = config.var.username;
in {
  sops = {
    age.keyFile = "/home/${username}/.config/sops/age/keys.txt";
    defaultSopsFile = ./secrets.yaml;
    secrets = {
      sshconfig = {
        owner = username;
        path = "/home/${username}/.ssh/config";
        mode = "0600";
      };
      ssh-github-key = {
        owner = username;
        path = "/home/${username}/.ssh/github";
        mode = "0600";
      };
      signing-key = {
        owner = username;
        path = "/home/${username}/.ssh/key";
        mode = "0600";
      };
      signing-pub-key = {
        owner = username;
        path = "/home/${username}/.ssh/key.pub";
        mode = "0600";
      };
    };
  };

  environment.systemPackages = with pkgs; [
    sops
    age
  ];
}
