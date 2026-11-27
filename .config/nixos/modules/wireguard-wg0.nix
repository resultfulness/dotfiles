{
  lib,
  config,
  ...
}: {
  options.wireguard-wg0 = {
    addr = lib.mkOption { type = lib.types.str; };
    privateKeyFile = lib.mkOption { type = lib.types.str; };
  };
  config = let
    cfg = config.wireguard-wg0;
    subnet = "10.165.224";
    domain = "lan";
  in {
    networking.wg-quick.interfaces.wg0 = {
      address = [ (subnet + "." + cfg.addr + "/24") ];
      privateKeyFile = cfg.privateKeyFile;
      peers = [
        {
          publicKey = "NWfA/FnjvtxuXRpr/JDzPHCAxF8Ts1bNBlg0NAnxN2g=";
          allowedIPs = [ (subnet + ".0/24") ];
          endpoint = "192.168.0.111:51820";
          persistentKeepalive = 25;
        }
      ];
    };

    services.resolved.dnsDelegates.${domain}.Delegate = {
      DNS = [ (subnet + ".1") ];
      Domains = [ domain ];
    };
  };
}
