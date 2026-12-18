# https://firefox-admin-docs.mozilla.org/reference/policies

{
  # Bookmarks
  NoDefaultBookmarks = true;

  # Browser UI
  DisplayMenuBar = "default-off";

  # Browsing restrictions
  # Certificate management
  # Cloud reporting
  # Content settings
  AIChatbot = {
    Providers = "off";
    Prompts = "off";
  };

  # Device update settings
  # Downloads
  # Extensions
  # Local data storage
  DisableFormHistory = true;

  # Miscellaneous
  DisableTelemetry = true;

  # Network security
  EnableTrackingProtection = {
    Locked = true;

    Value = true;
    Cryptomining = true;
    Fingerprinting = true;
    EmailTracking = true;
    SuspectedFingerprinting = true;
    BaselineExceptions = true;
    ConvenienceExceptions = false;
  };
  HttpsOnlyMode = "enabled";
  PostQuantumKeyAgreementEnabled = true;

  # Password manager
  AutofillAddressEnabled = false;
  AutofillCreditCardEnabled = false;
  OfferToSaveLogins = false;
  PasswordManagerEnabled = false;

  # Printing
  # Search
  SearchBar = "unified";
  SearchSuggestEnabled = false;

  # Security
  # Startup
  FirefoxHome = {
    Locked = true;

    Widgets.Enabled = false;
  };
}
