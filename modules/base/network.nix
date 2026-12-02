{ self, ... }: {
  den.aspects.network = {
    nixos = { pkgs, ... }: {
      networking = {
        networkmanager = {
          enable = true;
          dns = "none";
          appendNameservers = [
            "1.1.1.1"
          ];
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
