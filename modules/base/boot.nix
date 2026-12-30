{ inputs, ... }: {
  den.aspects.boot = {
    nixos = { pkgs, lib, ... }: {
      boot.loader.timeout = 0;
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      zramSwap = {
        enable = true;
        memoryPercent = 50;
        algorithm = "zstd";
        priority = 100;
      };

      nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];
      boot.kernelPackages = lib.mkDefault pkgs.cachyosKernels.linuxPackages-cachyos-hardened;
      
      # Comment above parameter to install NixOS (If you don't, you will have a wait for a while for kernel to install)
      # boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
      
      nix.settings = {
        extra-substituters = [
        "https://cache.xinux.uz"
        "https://cache.lantian.pub/lantian"
        ];

        trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "cache.xinux.uz:BXCrtqejFjWzWEB9YuGB7X2MV4ttBur1N8BkwQRdH+0="
        ];
      };
    };
  };
}
