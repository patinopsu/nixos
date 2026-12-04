{ inputs, ... }: {
  den.aspects.antra = {
    nixos = { pkgs, ... }: {
      # environment.systemPackages = [
      #   inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.antra
      # ];
    };
  };

  perSystem = { pkgs, ... }: {
    packages.antra = let
      pname = "antra";
      version = "2.0.0";

      src = pkgs.fetchurl {
        url = "https://github.com/anandprtp/Antra/releases/download/v${version}/Antra-Linux.AppImage";
        hash = "sha256-0Mgro92rmaFdOZ4sq58q8/SGUxPUAwIYDlpVoFnqSro=";
      };

      appimageContents = pkgs.appimageTools.extractType2 {
        inherit pname version src;
      };
    in pkgs.appimageTools.wrapType2 {
      inherit pname version src;

      extraPkgs = pkgs: with pkgs; [
        webkitgtk_4_1
        libsoup_3
      ];

      extraInstallCommands = ''
        # Install desktop entry and 512x512 icon from extracted squashfs
        install -Dm444 ${appimageContents}/usr/share/applications/Antra.desktop \
          $out/share/applications/antra.desktop
        install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/Antra.png \
          $out/share/icons/hicolor/512x512/apps/Antra.png

        # Point the desktop entry Exec line to the Nix-wrapped binary
        sed -i "s|^Exec=[^ ]*|Exec=$out/bin/${pname}|" \
          $out/share/applications/antra.desktop
      '';
    };
  };
}
