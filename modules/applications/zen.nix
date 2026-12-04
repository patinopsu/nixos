{ inputs, ... }: {
  den.aspects.zen = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        (inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta.override {
          extraPolicies = {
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

          nativeMessagingHosts = [
            pkgs._1password-gui
          ];
        })
      ];

      environment.etc."1password/custom_allowed_browsers" = {
        text = ''
          .zen-wrapped
          .zen-beta-wrapped
          .zen-twilight-wrapped
          zen
          zen-twilight
        '';
        mode = "0755";
      };
    };

    hjem = { lib, ... }: {
      files.".mozilla/native-messaging-hosts/com.1password.1password.json" = {
        generator = lib.generators.toJSON { };
        value = {
          name = "com.1password.1password";
          description = "1Password BrowserSupport";
          path = "/run/wrappers/bin/1Password-BrowserSupport";
          type = "stdio";
          allowed_extensions = [
            "{0a75d802-9aed-41e7-8daa-24c067386e82}"
            "{25fc87fa-4d31-4fee-b5c1-c32a7844c063}"
            "{d634138d-c276-4fc8-924b-40a0ea21d284}"
          ];
        };
      };
    };
  };
}
