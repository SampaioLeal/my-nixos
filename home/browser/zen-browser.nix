{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser = {
    enable = true;
    nativeMessagingHosts = [
      # pkgs.firefoxpwa
    ];

    policies = lib.mkForce {
      OfferToSaveLogins = false;
      NoDefaultBookmarks = true;
      DisableTelemetry = true;
      DisableFeedbackCommands = true;
      DisableFirefoxStudies = true;
      DisableAppUpdate = true;
      AutofillAddressEnabled = true;
      AutofillCreditCardEnabled = false;
    };

    profiles.sampaiol = {
      search = {
        force = true;
        default = "google";
      };

      settings = {
        browser = {
          tabs.warnOnClose = false;
          download.panel.shown = true;
        };

        "zen.view.sidebar-expanded" = false;
        "zen.workspaces.continue-where-left-off" = true;
        "zen.workspaces.force-container-workspace" = true;
        "zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url" = true;

        # "font.name.serif.x-western" = "FiraCode Nerd Font";

        "intl.locale.requested" = "pt-BR,en-US";

        "layout.css.prefers-color-scheme.content-override" = 0;
      };

      bookmarks = {
        force = true;
        settings = [
          {
            name = "Nix sites";
            toolbar = true;
            bookmarks = [
              {
                name = "homepage";
                url = "https://nixos.org/";
              }
              {
                name = "wiki";
                tags = [
                  "wiki"
                  "nix"
                ];
                url = "https://wiki.nixos.org/";
              }
            ];
          }
        ];
      };

      containersForce = true;
      containers = {
        Personal = {
          color = "blue";
          icon = "fingerprint";
          id = 1;
        };
        Work = {
          color = "orange";
          icon = "briefcase";
          id = 2;
        };
      };

      spacesForce = true;
      spaces =
        let
          containers = config.programs.zen-browser.profiles.sampaiol.containers;
        in
        {
          Personal = {
            position = 1000;
            icon = "😎";
            container = containers.Personal.id;
            theme = {
              type = "gradient";
              opacity = 0.8;
              texture = 0.0;
              colors = [
                {
                  red = 3;
                  green = 74;
                  blue = 90;
                  algorithm = "floating";
                  type = "explicit-lightness";
                }
              ];
            };

            pins = {
              Calendar = {
                url = "https://calendar.google.com/calendar/u/0/r";
                container = containers.Personal.id;
                isEssential = true;
                position = 101;
              };
              Gmail = {
                url = "https://gmail.com/";
                container = containers.Personal.id;
                isEssential = true;
                position = 102;
              };
              Gemini = {
                url = "https://gemini.google.com/app";
                container = containers.Personal.id;
                isEssential = true;
                position = 103;
              };
              Keep = {
                url = "https://keep.google.com";
                container = containers.Personal.id;
                isEssential = true;
                position = 104;
              };
              WhatsApp = {
                url = "https://web.whatsapp.com/";
                container = containers.Personal.id;
                isEssential = true;
                position = 105;
              };
            };
          };

          Work = {
            position = 2000;
            icon = "💼";
            container = containers.Work.id;
            theme = {
              type = "gradient";
              colors = [
                {
                  red = 10;
                  green = 10;
                  blue = 10;
                  algorithm = "floating";
                  type = "explicit-lightness";
                }
              ];
              opacity = 0.7;
              texture = 0.0;
            };

            pins = {
              Instagram = {
                url = "https://www.instagram.com/zapurbano.com.br";
                container = containers.Work.id;
                isEssential = true;
                position = 201;
              };
              ProtonMail = {
                url = "https://mail.proton.me/u/1/inbox";
                container = containers.Work.id;
                isEssential = true;
                position = 202;
              };
              Stripe = {
                url = "https://dashboard.stripe.com";
                container = containers.Work.id;
                isEssential = true;
                position = 203;
              };
              AWS = {
                url = "https://us-east-1.console.aws.amazon.com/console/home";
                container = containers.Work.id;
                isEssential = true;
                position = 204;
              };
            };
          };
        };

      pinsForce = true;
      pinsForceAction = "demote";
    };
  };
}
