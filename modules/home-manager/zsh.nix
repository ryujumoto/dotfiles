{ ... }:

{
  programs.zsh = {
    enable = true;
    sessionVariables = {
      EDITOR = "vim";
    };
    syntaxHighlighting = {
      enable = true;
    };
  };
}
