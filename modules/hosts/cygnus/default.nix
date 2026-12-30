{ self, inputs, den, ... }: {
  den.hosts.x86_64-linux.t14gen1 = {
    users.patin = {};
  };

  den.aspects.t14gen1 = { host, ... }: {
    includes = [
      # --- Core --- #
      den.aspects.boot
      den.aspects.network
      den.aspects.nix
      den.aspects.plasma
      den.aspects.plymouth

      # --- Hardware Driver --- #
      den.aspects.intelgpu
      den.aspects.android

      # --- Security --- #
      den.aspects.hardening
      den.aspects.sudo
      den.aspects.secureboot
      den.aspects.ssh

      # --- CLI / Programs --- #
      den.aspects.git
      den.aspects.flatpak
      den.aspects.onepassword
      den.aspects.discord
      den.aspects.blip
      den.aspects.vscode
      den.aspects.distrobox
    ];

    nixos = { config, lib, pkgs, user, ... }: {
      imports = [
        inputs.disko.nixosModules.disko
        # inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t14-intel-gen1
      ];

      services.upower.enable = true;
      services.tlp.settings = {
        CPU_ENERGY_PERF_POLICY_ON_AC = "";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_performance";
        DISK_APM_LEVEL_ON_BAT = "254 254";
        PLATFORM_PROFILE_ON_BAT= "balanced";
        INTEL_GPU_POWER_PROFILE_ON_BAT= "balance";
        SOUND_POWER_SAVE_ON_AC = 0;
        SOUND_POWER_SAVE_ON_BAT = 0;
        SOUND_POWER_SAVE_CONTROLLER = "N";
      };

      hardware.graphics.extraPackages = lib.mkForce (with pkgs; [
        vpl-gpu-rt
        intel-media-driver
        intel-compute-runtime
      ]);

      # services.gaze.settings.cameras = {
      #   dark_luma_threshold = 20;
      #   rgb = "usb:04f2:b6d0";
      #   emitter_enabled = true;
      #   ir = "usb:04f2:b6d0";
      # };

      boot.initrd.availableKernelModules = [ "tpm_tis" "xhci_pci" "nvme" "usbhid" "usb_storage" "rtsx_pci_sdmmc" "sd_mod" ];
      boot.initrd.kernelModules = [ "dm-snapshot" ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      users.users.patin = {
        isNormalUser = true;
        description = "Patin Muangjan";
	      initialPassword = "changeme";
        extraGroups = [ "wheel" ];
        shell = self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedZsh;
        openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAPcnQixOcSFDXb048kACJ9dqJzwTlFarJoj6vaEb9g7" ];
      };

      hardware.enableAllFirmware = true;
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
      services.hardware.bolt.enable = true;

      time.timeZone = "Asia/Bangkok";
      networking.hostName = "cygnus";

      boot.lanzaboote.configurationLimit = 8;
      boot.lanzaboote.measuredBoot = {
        enable = true;
        pcrs = [ 0 4 7 ];
      };

      swapDevices = [
        {
          device = "/swap/swapfile";
          size = 8192;
          priority = 10;
        }
      ];
    
      services.throttled.enable = true;

      fileSystems."/".neededForBoot = true;
      fileSystems."/nix".neededForBoot = true;

      disko.devices.disk.main.device = "/dev/disk/by-id/nvme-KINGBANK_KP230_CP153BB2304897";
      disko.devices.disk.main.type = "disk";
      disko.devices.disk.main.content.type = "gpt";

      disko.devices.disk.main.content.partitions.esp = {
        priority = 1;
        name = "ESP";
        size = "4G";
        type = "EF00";
        content = {
          type = "filesystem";
          format = "vfat";
          mountpoint = "/boot";
          mountOptions = [ "umask=0077" ];
        };
      };

      disko.devices.disk.main.content.partitions.luks = {
        size = "100%";
        content = {
          type = "luks";
          name = "crypted";
          extraFormatArgs = [
            "--type luks2"
            "--cipher aes-xts-plain64"
            "--key-size 512"
            "--hash sha3-512"
            "--iter-time 2000"
            "--pbkdf argon2id"
            "--sector-size 4096"
          ];
          settings = {
            allowDiscards = true;
          };
          content = {
            type = "lvm_pv";
            vg = "pool";
          };
        };
      };

      disko.devices.lvm_vg.pool.type = "lvm_vg";
      disko.devices.lvm_vg.pool.lvs.sys = {
        size = "128G";
        content = {
          type = "btrfs";
          extraArgs = [ "-f -L NixOS" ];
          subvolumes = {
            "/@" = {
              mountpoint = "/";
              mountOptions = [
                "compress=zstd:1"
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };

            "/@nix" = {
              mountpoint = "/nix";
              mountOptions = [
                "compress=zstd:1"
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };

            "/@swap" = {
              mountpoint = "/swap";
              mountOptions = [
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };
          };
        };
      };

      disko.devices.lvm_vg.pool.lvs.magari = {
        size = "100%FREE";
        content = {
          type = "btrfs";
          extraArgs = [ "-f" "-L" "'Isaki Magari'" ];
          subvolumes = {
            "/@" = {
              mountpoint = "/mnt/magari";
              mountOptions = [
                "compress=zstd:1"
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };
            "/@home" = {
              mountpoint = "/home";
              mountOptions = [
                "compress=zstd:1"
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };
            "/@srv" = {
              mountpoint = "/srv";
              mountOptions = [
                "compress=zstd:1"
                "ssd"
                "noatime"
                "discard=async"
                "space_cache=v2"
              ];
            };
          };
        };
      };

    };

  };
}