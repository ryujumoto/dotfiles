{ ... }:

{
  programs.zsh = {
    enable = true;

    initContent = ''
      . "$HOME/.cargo/env"
      source ~/.zsh/git-prompt.sh
      fpath=(~/.zsh $fpath)
      zstyle ':completion:*:*:git:*' script ~/.zsh/git-completion.bash
      autoload -Uz compinit && compinit

      export PATH="$HOME/.local/bin:$PATH"
    '';

    profileExtra = ''
      eval "$(/opt/homebrew/bin/brew shellenv)"
      . "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"
    '';
  };
}
