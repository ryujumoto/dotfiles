{ ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    presets = [ "nerd-font-symbols" ];

    settings = {
      add_newline = true;

      format = "$directory$git_branch$character";

      directory = {
        truncation_symbol = "…/";
        truncate_to_repo = false;
      };

      git_branch = {
        format = "[$symbol$branch(:$remote_branch)]($style) ";
      };
    };
  };
}
