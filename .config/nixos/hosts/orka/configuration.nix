{pkgs, ...}: {
  imports = [ ./hardware-configuration.nix ];

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
  };

  networking.hostName = "orka";
  networking.interfaces.enp10s0.wakeOnLan.enable = true;

  environment.systemPackages = with pkgs; [
    qbittorrent

    eww
    way-edges
    wlr-which-key
    xwayland-satellite
  ];

  programs.niri.enable = true;
  programs.sway = {
    enable = true;
    package = pkgs.swayfx;
    wrapperFeatures.gtk = true;
    extraPackages = [];
  };
}
