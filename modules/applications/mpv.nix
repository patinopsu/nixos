{
  den.aspects.mpv = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.mpv ];
    };
  };
}
