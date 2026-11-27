{...}: {
  imports = [
    ./configuration.nix
    ../../modules/core
    ../../modules/desktop
    ../../modules/syncthing.nix
    ../../modules/dev.nix
    ../../modules/cli.nix
    ../../modules/docker.nix
    ../../modules/wireguard-home.nix
  ];

  wireguard-home = {
    addr = "5";
    privateKeyFile = "/home/alice/.config/wireguard/haai.lancat.key";
  };
}
