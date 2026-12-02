{
  den.aspects.docker = {
    nixos = { lib, ... }: {
      boot.kernelModules = [
        "overlay"

        "veth"
        "bridge"
        "tun"
        "tap"

        "ip_tables"
        "iptable_nat"
        "iptable_filter"
        "xt_addrtype"
        "xt_conntrack"
        "nf_tables"
        "nft_compat"
        "nft_chain_nat"
        "nft_reject"
        "xt_tcpudp"
        "xt_nat"
        "xt_REJECT"
      ];

      systemd.user.services.docker = {
        unitConfig = { ConditionUser = lib.mkForce "docker"; };
      };
      
      virtualisation.docker = {
        enable = false;
        storageDriver = lib.mkDefault "btrfs";
        rootless = {
          enable = true;
          setSocketVariable = true;
          daemon.settings = {
            dns = [ "9.9.9.9" "1.1.1.1" ];
            registry-mirrors = [ "https://mirror.gcr.io" ];
          };
        };
      };

      users.groups.docker = {};
      users.users.docker  = {
        isSystemUser = true;
        description = "Rootless Docker service user";
        group = "docker";
        extraGroups = [ "adm" "systemd-journal" ];
        home = "/srv/docker";
        createHome = true;
        linger = true;
        subUidRanges = [ { startUid = 200000; count = 65536; } ];
        subGidRanges = [ { startGid = 200000; count = 65536; } ];
      };
    };
  };
}
