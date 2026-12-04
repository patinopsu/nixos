{ self, inputs, ... }: {
  den.aspects.kitty = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedKitty ];
    };
  };

  perSystem = { config, pkgs, ... }: {
    packages.wrappedKitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
      settings = {
        background_blur = "1";
        background_opacity = "0.7";
        window_margin_width = "10";

        font_family = "JetBrainsMono Nerd Font";
        font_size = 12;

        tab_bar_min_tabs = 1;
        tab_bar_edge = "bottom";
        tab_bar_style = "powerline";
        tab_powerline_style = "slanted";
        tab_title_template = "{title}{' :{}:'.format(num_windows) if num_windows > 1 else ''}";
      };
    };
  };
}
