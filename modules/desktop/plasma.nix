{ inputs, den, ... }: {
  den.aspects.plasma = {
    includes = [
      den.aspects.i18n
      den.aspects.i2c
      den.aspects.stylix
      den.aspects.kitty
      den.aspects.mpv
    ];

    nixos = { pkgs, ... }: {
      services.displayManager.plasma-login-manager.enable = true;
      services.desktopManager.plasma6.enable = true;

      environment.systemPackages = with pkgs; [
        klassy
        kwin-script-geometry-change
        inputs.kwin-effects-better-blur-dx.packages.${pkgs.stdenv.hostPlatform.system}.default
        (pkgs.stdenv.mkDerivation rec {
          pname = "waywallen-kde";
          version = "0.4.9";

          src = pkgs.fetchurl {
            url = "https://github.com/waywallen/waywallen-display/releases/download/v${version}/waywallen-kde-${version}-x86_64.zip";
            hash = "sha256-Epy6SMrod03zB8Uh2lhi4UMPTDxxDgoACRIsu8/OYEk=";
          };

          nativeBuildInputs = [ pkgs.unzip ];

          unpackPhase = ''
            unzip $src -d source
            cd source
          '';

          installPhase = ''
            mkdir -p $out/share/plasma/wallpapers/org.waywallen.kde
            cp -r * $out/share/plasma/wallpapers/

            if [ -d "qml" ]; then
              mkdir -p $out/lib/qt-6/qml
              cp -r qml/* $out/lib/qt-6/qml/
            fi
          '';
        })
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
