{...}: {
  virtualisation.docker.enable = true;
  users.users.alice.extraGroups = [ "docker" ];
}
