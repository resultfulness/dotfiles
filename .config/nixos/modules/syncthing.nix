{...}: {
  services.syncthing = {
    enable = true;
    user = "alice";
    configDir = "/home/alice/.local/state/syncthing";
  };
}
