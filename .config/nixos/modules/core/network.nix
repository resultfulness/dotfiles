{...}: {
  networking = {
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };
    firewall.enable = false;
  };
  users.users.alice.extraGroups = [ "networkmanager" ];

  services.resolved.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;
}
