{ config, pkgs, inputs, catppuccin, ... }:

{
  stylix.targets.librewolf = {
      profileNames = [ "nixos" ];
      colorTheme.enable = true; #probably looks like garb
    };

  programs = {
      librewolf = {
          enable = true;
          settings = {
              "identity.fxaccounts.enabled" = true;
            };
          profiles.nixos = {
              id = 0;
              isDefault = true;
              extensions.force = true;
              extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
              firefox-color
              keepassxc-browser
                ];
              settings = {
                  "sidebar.verticalTabs" = true;
                  "sidebar.visibility" = "expand-on-hover";
                  "sidebar.main.tools" = "bookmarks,history";
                  "browser.display.use_document_fonts" = "0";
                  "browser.toolbars.bookmarks.visibility" = "newtab";
                };
              search = {
                  force = true;
                  engines = {
                      nix-packages = {
                          name = "Nix Packages";
                          urls = [{
                              template = "https://search.nixos.org/packages";
                              params = [
                                  { name = "query"; value = "{searchTerms}"; }
                              ];
                            }];
                          icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                          definedAliases = [ "@np" ];
                        };
                      nix-options = {
                          name = "Nix Options";
                          urls = [{
                              template = "https://search.nixos.org/options";
                              params = [
                                  { name = "query"; value = "{searchTerms}"; }
                                ];
                            }];
                          icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                          definedAliases = [ "@no" ];
                        };
                      home-options = {
                          name = "Home Options";
                          urls = [{
                              template = "https://search.nixos.org/options";
                              params = [
                                  { name = "query"; value = "{searchTerms}"; }
                                  { name = "source"; value = "home_manager"; }
                                ];
                            }];
                          icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                          definedAliases = [ "@hm" ];
                        };
                    };
                };
            };
        };
    };
  }

