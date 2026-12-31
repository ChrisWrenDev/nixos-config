{pkgs-unstable, ...}: {
  services.ollama = {
    enable = true;
    package = pkgs-unstable.ollama;
    loadModels = ["qwen3.6:35b-a3b"];
  };
}
