{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    sessionVariables = {
      EDITOR = "vim";
    };
    syntaxHighlighting = {
      enable = true;
    };
  };
}
