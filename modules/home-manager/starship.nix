{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    presets = [ "nerd-font-symbols" ];

    settings = {
      add_newline = false;

      format = "$directory$git_branch$character";

      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };
    };
  };
}
