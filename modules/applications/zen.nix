{ inputs, ... }: {
  den.aspects.zen = { host, user, ... }: {
    homeManager = {
      imports = [
        inputs.zen-browser.homeModules.beta
      ];

      programs.zen-browser = {
        enable = true;
        setAsDefaultBrowser = true;
        policies = {
          AutofillAddressEnabled = true;
          AutofillCreditCardEnabled = false;
          DisableAppUpdate = true;
          DisableFeedbackCommands = true;
          DisableFirefoxStudies = true;
          DisablePocket = true;
          DisableTelemetry = true;
          DontCheckDefaultBrowser = true;
          NoDefaultBookmarks = true;
          OfferToSaveLogins = false;
        };
        profiles."279p" = {
          sine.enable = true;
          sine.mods = [ "642854b5-88b4-4c40-b256-e035532109df" ];
        };
      };
      
      stylix.targets.zen-browser.enable = false;
    };
  };
}
