{pkgs, ...}: {
  imports = [ ./hardware-configuration.nix ];

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };
  programs.droidcam.enable = true;

  networking.hostName = "orka";
  networking.interfaces.enp10s0.wakeOnLan.enable = true;

  environment.systemPackages = with pkgs; [
    qbittorrent
  ];
}
