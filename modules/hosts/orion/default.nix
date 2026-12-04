{ self, inputs, den, ... }: {

  den.hosts.x86_64-linux.orion = {
    users.patin = {};
    settings = {
      prettyName = "Workstation";
      aka = "Unsual Changes of Two";
    };
  };

  den.aspects.orion = {
    includes = [
      # --- Core --- #
      den.aspects.boot
      den.aspects.network
      den.aspects.nix
      den.aspects.plasma
      den.aspects.plymouth

      # --- Hardware Driver --- #
      den.aspects.intelgpu
      den.aspects.nvidia
      den.aspects.android

      # --- Security --- #
      den.aspects.hardening
      den.aspects.sudo
      den.aspects.secureboot
      den.aspects.ssh
      #den.aspects.secrets

      # --- Services --- #
      den.aspects.docker
      den.aspects.tailscale

      # --- CLI / Programs --- #
      den.aspects.git
      den.aspects.flatpak
      den.aspects.onepassword
      den.aspects.discord
      den.aspects.blip
      den.aspects.zen
      den.aspects.vscode
      den.aspects.distrobox
      den.aspects.gaming-meta
    ];

    nixos = { config, lib, pkgs, ... }: {
      imports = [
        inputs.disko.nixosModules.disko
      ];

      boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usb_storage" "usbhid" "sd_mod" ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" "ntsync" "uinput" ];
      boot.extraModulePackages = [ ];

      boot.kernelParams = [ "i915.enable_guc=3" "i915.enable_psr=0" "i915.enable_fbc=1" ];

      time.timeZone = "Asia/Bangkok";
      networking.hostName = "orion";

      users.users.patin = {
        isNormalUser = true;
        description = "Patin Muangjan";
	      initialPassword = "changeme";
        extraGroups = [ "wheel" ];
        shell = self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedZsh;
        openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAPcnQixOcSFDXb048kACJ9dqJzwTlFarJoj6vaEb9g7" ];
      };

      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

      boot.initrd.luks.devices."weathering" = {
        device = "/dev/disk/by-id/ata-CT500BX500SSD1_2442E98FEBF5";
        allowDiscards = true;
      };

      environment.systemPackages = with pkgs; [ 
        wget
        inputs.self.packages.${pkgs.system}.antra
      ];

      hardware.uinput.enable = true;
      hardware.opentabletdriver.enable = true;
      
      programs.nix-ld.enable = true;

      fileSystems."/mnt/weathering" = {
        device = "/dev/mapper/weathering";
        fsType = "btrfs";
        options = [
          "subvol=@"
          "nofail"
          "compress=zstd:1"
          "ssd"
          "noatime"
          "discard=async"
          "space_cache=v2"
        ];
      };

      fileSystems."/srv/wtg" = {
        device = "/dev/mapper/weathering";
        fsType = "btrfs";
        options = [
          "subvol=@sys"
          "nofail"
          "compress=zstd:1"
          "ssd"
          "noatime"
          "discard=async"
          "space_cache=v2"
        ];
      };

      fileSystems."/".neededForBoot = true;
      fileSystems."/nix".neededForBoot = true;

      disko.devices.disk.main = {
        device = "/dev/disk/by-id/nvme-HS-SSD-E3000_256G_30129830267";
        type = "disk";
        content = {
          type = "gpt";

          partitions.esp = {
            name = "ESP";
            size = "4G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
            };
          };

          partitions.root = {
            name = "root";
            size = "100%";
            content = {
              type = "luks";
              name = "twilight";
              settings = {
                allowDiscards = true;
              };

              extraFormatArgs = [
                "--type luks2"
                "--cipher aes-xts-plain64"
                "--key-size 512"
                "--hash sha3-512"
                "--iter-time 2000"
                "--pbkdf argon2id"
                "--sector-size 4096"
              ];

              content = {
                type = "btrfs";
                extraArgs = [ "-f" "-L" "NixOS" ];

                subvolumes = {
                  "/@" = {
                    mountOptions = [
                      "compress=zstd:1"
                      "ssd"
                      "noatime"
                      "discard=async"
                      "space_cache=v2"
                    ];
                    mountpoint = "/";
                  };

                  "/@nix" = {
                    mountOptions = [
                      "compress=zstd:1"
                      "ssd"
                      "noatime"
                      "discard=async"
                      "space_cache=v2"
                    ];
                    mountpoint = "/nix";
                  };

                  "/@srv" = {
                    mountOptions = [
                      "compress=zstd:1"
                      "ssd"
                      "noatime"
                      "discard=async"
                      "space_cache=v2"
                    ];
                    mountpoint = "/srv";
                  };

                  "/@home" = {
                    mountOptions = [
                      "compress=zstd:1"
                      "ssd"
                      "noatime"
                      "discard=async"
                      "space_cache=v2"
                    ];
                    mountpoint = "/home";
                  };
                };
              };
            };
          };
        };
      };
    };

    homeManager = {
      xdg.userDirs = {
        enable = false;
        documents = "/mnt/d/Documents";
        download = "/mnt/d/Downloads";
        projects = "/mnt/d/Projects";
        pictures = "/mnt/d/Pictures";
        videos = "/mnt/d/Videos";
        music = "/mnt/d/Music";
      };
    };
  };
}
