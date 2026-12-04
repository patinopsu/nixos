{ self, inputs, ... }: {
  den.aspects.stylix = {
    nixos = { pkgs, ... }: {
      imports = [ inputs.stylix.nixosModules.stylix ];
      fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono];
      stylix = {
        enable = true;
        autoEnable = false;
        polarity = "dark";
        base16Scheme = "${self.outPath}/assets/color-palette.yaml";
        enableReleaseChecks = false;

        fonts = {
          monospace = {
            name = "JetBrainsMono Nerd Font";
          };
          
          sizes = {
            terminal = 12;
          };
        };

        opacity = {
          desktop = 0.80;
          terminal = 0.80;
          applications = 0.80;
        };

        cursor = {
          name = "WhiteSur-cursors";
          package = pkgs.whitesur-cursors;
          size = 24;
        };
      };

      programs.dconf.profiles.user.databases = [{
        settings = {
          "org/gnome/desktop/wm/preferences" = {
            button-layout = "appmenu:minimize,maximize,close";
          };
        };
      }];
    };
  };
}
