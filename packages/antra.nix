/** 
                                        !!! NOTICE !!!
    This is my first time package something, I did use LLM to help me package this and it's a huge helping hand for me.
                  Any way to any one reading this, please go easy on me :3
*/

{
  perSystem = { pkgs, ... }: let 
    antraPkg = pkgs.appimageTools.wrapType2 rec {
      pname = "Antra";
      version = "2.0.0";

      src = pkgs.fetchurl {
        url = "https://github.com/anandprtp/Antra/releases/download/v${version}/Antra-Linux.AppImage";
        hash = "sha256-0Mgro92rmaFdOZ4sq58q8/SGUxPUAwIYDlpVoFnqSro=";
      };

      appimageContents = pkgs.appimageTools.extract {
        inherit pname version src;
      };

      extraPkgs = pkgs: with pkgs; [
        webkitgtk_4_1
        libsoup_3
      ];

      extraInstallCommands = ''
        install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
        cp -r ${appimageContents}/usr/share/icons $out/share
        ln -s $out/bin/${pname} $out/bin/antra
      '';

      meta = {
        description = "Lossless music library downloader";
        homepage = "https://antra.hoshi.cfd";
        license = pkgs.lib.licenses.unfree;
        mainProgram = "antra";
        platforms = [ "x86_64-linux" ];
      };
    };
  in {
    packages.antra = antraPkg;
    apps.antra = {
      type = "app";
      program = "${antraPkg}/bin/antra";
    };
  };
}