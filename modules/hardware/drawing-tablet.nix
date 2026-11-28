{
  den.aspects.drawing-tablet = { host, user, ... }: {
    nixos = {

      hardware.uinput.enable = true;
      boot.kernelModules = [ "uinput" ];

      hardware.opentabletdriver.enable = true;
    };
  };
}
