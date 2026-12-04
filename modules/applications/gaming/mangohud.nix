{
  den.aspects.mangohud = {
    nixos = { pkgs, ... }:{
      environment.systemPackages = [
        pkgs.mangohud
      ];
    };
  };
}
