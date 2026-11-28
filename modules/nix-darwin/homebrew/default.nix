{ ... }:

{
  homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "uninstall";
      upgrade = true;
    };
    casks = [
      "docker-desktop"
      "google-chrome"
      "ghostty"
      "obsidian"
      "slack"
    ];
    masApps = {
      "Amazon Kindle" = 302584613;
      "Keynote" = 409183694;
      "LINE" = 539883307;
    };
  };
}
