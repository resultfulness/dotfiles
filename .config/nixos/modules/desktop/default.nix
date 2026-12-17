{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./audio.nix
    inputs.otter-launcher.nixosModules.default 
  ];

  programs.hyprland.enable = true;
  programs.otter-launcher.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.comic-shanns-mono
    nerd-fonts.noto
  ];

  environment.systemPackages = with pkgs; let
    zen-browser = inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default;
  in [
    adwaita-icon-theme
    alacritty-graphics
    awww
    mako
    fsel
    quickshell
    socat
    libnotify
    wl-clipboard
    hyprlock
    hyprpicker
    grim
    slurp
    satty
    sunsetr
    strawberry
    file-roller
    keepassxc
    libreoffice-qt
    hunspell
    hunspellDicts.pl_PL
    moonlight-qt
    mpv
    nsxiv
    signal-desktop
    tenacity
    zathura
    anki
    zen-browser
    (writeScriptBin "zen-browser" ''${zen-browser}/bin/zen-beta "$@"'')
    discord
    discover-overlay
    yazi
    dragon-drop
    wiremix
    brightnessctl
    playerctl
    xdg-utils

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
