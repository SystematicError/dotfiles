{
  inputs,
  pkgs,
  ...
}: {
  programs.librewolf = {
    enable = true;

    profiles = let
      defaultSettings = {
        "sidebar.verticalTabs" = true;
        "sidebar.main.tools" = "bookmarks,history";
        "browser.toolbars.bookmarks.visibility" = "never";
      };

      defaultSearch = {
        force = true;

        engines = {
          duckduckgo = {
            definedAliases = ["@duckduckgo" "@ddg"];
            icon = "https://duckduckgo.com/favicon.ico";
            updateInterval = 7 * 24 * 60 * 60 * 1000;

            urls = [
              {
                template = "https://duckduckgo.com";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
          };

          youtube = {
            definedAliases = ["@youtube" "@yt"];
            icon = "https://youtube.com/favicon.ico";
            updateInterval = 7 * 24 * 60 * 60 * 1000;

            urls = [
              {
                template = "https://www.youtube.com/results";
                params = [
                  {
                    name = "search_query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
          };

          "Nix Packages" = {
            definedAliases = ["@nixpkgs" "@np"];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";

            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "channel";
                    value = "unstable";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
          };
        };
      };
    in {
      everyday = {
        id = 0;

        extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          adaptive-tab-bar-colour
          keepassxc-browser
          sponsorblock
          web-clipper-obsidian
        ];

        settings = defaultSettings;

        search = defaultSearch // {
          default = "duckduckgo";
          privateDefault = "duckduckgo";
        };
      };

      paranoid = {
        id = 1;

        settings =
          defaultSettings
          // {
            "privacy.resistFingerprinting.letterboxing" = true;
            "network.http.referer.XOriginPolicy" = 2;
            "librewolf.jit.enabled-by-default" = false;
          };

        search = defaultSearch;
      };
    };
  };
}
