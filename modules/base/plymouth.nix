{
  den.aspects.plymouth = {
    nixos = {
      boot = {
        plymouth = {
          enable = true;
          theme = "bgrt";
        };
        
        consoleLogLevel = 3;
        kernelParams = [
          "quiet"
          "rd.udev.log_level=3"
          "rd.systemd.show_status=auto"
        ];
      };
      stylix.targets.plymouth.enable = false;
    };
  };
}
