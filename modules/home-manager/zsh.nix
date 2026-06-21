{ ... }:

{
  programs.zsh = {
    enable = true;

    initContent = ''
      export PATH="$HOME/.local/bin:$PATH"
    '';

    profileExtra = ''
      . "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"
    '';
  };
}
