{ ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion = {
      enable = true;
    };
    enableCompletion = true;
    history = {
      ignoreAllDups = true;
    };
    sessionVariables = {
      EDITOR = "vim";
    };
    syntaxHighlighting = {
      enable = true;
    };
  };
}
