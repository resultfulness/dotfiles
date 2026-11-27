{pkgs, ...}: {
  environment.systemPackages = [ pkgs.prismlauncher ];

  programs.steam = {
    enable = true;
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };
}
