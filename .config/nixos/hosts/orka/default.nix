{...}: {
  imports = [
    ./configuration.nix
    ../../modules/core
    ../../modules/desktop
    ../../modules/nvidia.nix
    ../../modules/gaming.nix
    ../../modules/docker.nix
    ../../modules/ddc.nix
    ../../modules/syncthing.nix
    ../../modules/dev.nix
    ../../modules/cli.nix
    ../../modules/wireguard-home.nix
    ../../modules/wireguard-wg0.nix
  ];

  wireguard-home = {
    addr = "3";
    privateKeyFile = "/home/alice/.config/wireguard/orka.lancat.key";
  };
  wireguard-wg0 = {
    addr = "31";
    privateKeyFile = "/home/alice/.config/wireguard/orka.lan.key";
  };
}
