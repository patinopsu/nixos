{ self, ... }: {
  den.aspects.network = {
    nixos = { pkgs, ... }: {
      networking = {
        networkmanager = {
          enable = true;
          wifi.backend = "iwd";
          dns = "none";
          appendNameservers = [
            "1.1.1.1"
          ];
        };

        wireless.iwd = {
          enable = true;

          settings = {
            General = {
              AddressRandomization = "network";
              AddressRandomizationRange = "full";
            };

            Settings = {
              AutoConnect = true;
            };
          };
        };

        firewall.enable = true;
        nftables.enable = true;
      };

      environment.systemPackages = with pkgs; [
        nftables
      ];
    };
  };
}
