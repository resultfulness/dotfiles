{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    starship
    p7zip
    unzip
    zip
    jq
    bat
    fd
    fzf
    ripgrep
  ];
}
