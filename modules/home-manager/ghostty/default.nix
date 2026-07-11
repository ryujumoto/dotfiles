{ lib, ... }:

{
  home.activation.ghosttyConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p $HOME/.config/ghostty
    ln -sfn $HOME/dotfiles/modules/home-manager/ghostty/config.ghostty $HOME/.config/ghostty/config.ghostty
  '';
}
