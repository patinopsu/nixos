{ self, ... }: {
  den.aspects.network = { host, ... }: {
    nixos = { config, ... }: {
      networking = {
        networkmanager = {
          enable = true;
          dns = "none";
          appendNameservers = lib.mkAfter [
            "1.1.1.1"
          ];
        };

        firewall.enable = true;
        nftables.enable = true;
      };
    };
  };
}
