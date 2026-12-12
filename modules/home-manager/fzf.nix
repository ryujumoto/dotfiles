{ ... }:

{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;

    defaultCommand = "fd --type f --hidden --exclude .git";
    defaultOptions = [
      "--height=40%"
      "--layout=reverse"
      "--border"
    ];

    changeDirWidget = {
      command = "fd --type d --hidden --exclude .git";
      options = [ "--preview 'eza --tree --level=2 --color=always --icons=always {}'" ];
    };

    fileWidget = {
      options = [ "--preview 'bat --color=always --style=numbers --line-range=:500 {}'" ];
    };
  };
}
