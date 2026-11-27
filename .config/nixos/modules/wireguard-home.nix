{
  lib,
  config,
  ...
}: {
  options.wireguard-home = {
    addr = lib.mkOption { type = lib.types.str; };
    privateKeyFile = lib.mkOption { type = lib.types.str; };
  };

  config = let
    cfg = config.wireguard-home;
    subnet = "10.69.42";
    domain = "lancat";
  in {
    networking.wg-quick.interfaces.wg-home = {
      address = [ (subnet + "." + cfg.addr + "/24") ];
      privateKeyFile = cfg.privateKeyFile;
      peers = [
        {
          publicKey = "8i2a9TP/jTtTOEZtOkuiMnC5+kL+vY5laeRqqGxJIR0=";
          allowedIPs = [ (subnet + ".0/24") ];
          endpoint = "192.168.33.10:51820";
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
