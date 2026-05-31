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

      # pnpm
      export PNPM_HOME="/Users/ryuju/Library/pnpm"
      case ":$PATH:" in
        *":$PNPM_HOME:"*) ;;
        *) export PATH="$PNPM_HOME:$PATH" ;;
      esac

      export PATH="$HOME/.local/bin:$PATH"
      export PATH="$PATH:$(go env GOPATH)/bin"
    '';

    profileExtra = ''
      eval "$(/opt/homebrew/bin/brew shellenv)"
    '';
  };
}
