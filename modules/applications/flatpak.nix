{ inputs, ... }: {
  den.aspects.flatpak = {
    nixos = { pkgs, ... }: {
      imports = [
        inputs.nix-flatpak.nixosModules.nix-flatpak
      ];

      services.flatpak.enable = true;
      services.flatpak.remotes = [
        {
          name = "flathub";
          location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
        }
        {
          name = "flathub-beta";
          location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";
        }
      ];

      services.flatpak.packages = [
        { appId = "io.github.kolunmi.Bazaar"; origin = "flathub"; }
      ];

      fonts.fontDir.enable = true;
      system.fsPackages = [ pkgs.bindfs ];
      fileSystems."/usr/share/fonts" = {
        device = "/run/current-system/sw/share/X11/fonts";
        fsType = "fuse.bindfs";
        options = [
          "ro"
          "x-gvfs-hide"
          "resolve-symlinks"
        ];
      };
    };
  };
}
