{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./bootloader.nix
    ./kanata.nix
    ./locale.nix
    ./network.nix
    ./nix-settings.nix
    ./ssh.nix
    ./user.nix
  ];

  programs.nix-ld.enable = true;
  programs.nh = {
    enable = true;
    flake = "/home/alice/.config/nixos";
  };

  environment.systemPackages = with pkgs; [
    git
    stow
  ];

  environment.etc.issue = lib.mkForce {
    source = pkgs.writeText "issue" ''
      [95malice's nixos linux-\r on \l[0m

    '';
  };

  system.stateVersion = "25.11";
}
