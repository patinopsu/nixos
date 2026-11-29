{
  den.aspects.workstation = { host, user, ... }: {
    nixos = {

      hardware.uinput.enable = true;
      boot.kernelModules = [ "uinput" ];

      hardware.opentabletdriver.enable = true;
    };
  };
}
