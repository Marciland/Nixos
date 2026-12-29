{
  programs.firefox = {
    enable = true;
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableFirefoxAccounts = false;
      DisableFormHistory = true;
      DisablePasswordReveal = true;
      DisableSetDesktopBackground = true;
      DisableProfileImport = true;
      DisableFeedbackCommands = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
      HTTPSOnlyMode = "force_enabled";
      DNSOverHTTPS = {
        Enabled = true;
        Locked = false;
      };
      FirefoxHome = {
        Search = true;
        TopSites = false;
        SponsoredTopSites = false;
        Highlights = false;
        Pocket = false;
        SponsoredPocket = false;
        Snippets = false;
      };
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        UrlbarInterventions = false;
        SkipOnboarding = true;
        MoreFromMozilla = false;
      };
      DontCheckDefaultBrowser = true;
      DisplayBookmarksToolbar = "newtab";
      SearchSuggestEnabled = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      ExtensionSettings = {
        "*".installation_mode = "blocked";
        "uBlock0@raymondhill.net" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        };
        "{cf3dba12-a848-4f68-8e2d-f9fadc0721de}" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/google-lighthouse/latest.xpi";
        };
      };
    };
  };
}
