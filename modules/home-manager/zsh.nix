{ ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion = {
      enable = true;
    };
    enableCompletion = true;
    sessionVariables = {
      EDITOR = "vim";
    };
    syntaxHighlighting = {
      enable = true;
    };
  };
}
