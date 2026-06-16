{ ... }:

{
  system = {
    defaults = {
      NSGlobalDomain = {
        AppleShowAllExtensions = true; # whether to show all file extensions in Finder
        AppleShowAllFiles = true; # whether to always show hidden files
      };
      finder = {
        FXDefaultSearchScope = "SCcf"; # change the default search scope
        FXPreferredViewStyle = "Nlsv"; # change the default finder view
        ShowPathbar = true; # show path breadcrumbs in finder windows
      };
    };
  };
}
