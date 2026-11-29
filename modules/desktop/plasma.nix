{ inputs, den, ... }: {
  den.aspects.plasma = { host, user, ... }: {
    includes = [
      den.aspects.i18n
      den.aspects.i2c
      den.aspects.fonts
      den.aspects.stylix
      den.aspects.kitty
      den.aspects.mpv
    ];

    nixos = { pkgs, ... }: {
      services.displayManager.plasma-login-manager.enable = true;
      services.desktopManager.plasma6.enable = true;

      environment.systemPackages = with pkgs; [
        kwin-script-geometry-change
      ];

      environment.plasma6.excludePackages = with pkgs.kdePackages; [
        elisa
        kate
        konsole
        khelpcenter
        discover
      ];
    };
  };
}
