{
  den.aspects.fonts = { host, ... }: {
    nixos = {
      fonts.fontconfig = {
        enable = true;
        subpixel.lcdfilter = "default";
        subpixel.rgba = "rgb";
        hinting.enable = true;
        hinting.style = "slight";
      };
    };
  };
}
