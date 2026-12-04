{ ... }:

{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    package = null;

    settings = {
      theme = "Cobalt Next Dark";

      copy-on-select = true;
      cursor-style = "bar";
      font-family = [
        "Hack Nerd Font Mono"
        "Hiragino Kaku Gothic ProN"
      ];
      font-size = 16;
      fullscreen = true;
      macos-option-as-alt = true;
      window-padding-x = 16;
      window-padding-y = 16;
    };
  };
}
