{ config, pkgs, ... }:

{
  home = {
    username = "ryuju";
    homeDirectory = "/Users/ryuju";

    # This value determines the Home Manager release that your configuration is
    # compatible with. This helps avoid breakage when a new Home Manager release
    # introduces backwards incompatible changes.
    #
    # You should not change this value, even if you update Home Manager. If you do
    # want to update the value, then make sure to first check the Home Manager
    # release notes.
    stateVersion = "26.05";
  };

  imports = [
    ./bat.nix
    ./claude-code.nix
    ./delta.nix
    ./deno.nix
    ./direnv.nix
    ./eza.nix
    ./fd.nix
    ./ffmpeg.nix
    ./fonts.nix
    ./fzf.nix
    ./gh.nix
    ./ghostty.nix
    ./git.nix
    ./gnumake.nix
    ./go.nix
    ./lazygit.nix
    ./neovim.nix
    ./nodejs.nix
    ./pnpm.nix
    ./protobuf.nix
    ./ripgrep.nix
    ./starship.nix
    ./tree.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  programs.home-manager.enable = true;
}
