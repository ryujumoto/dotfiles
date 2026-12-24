{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;

    # Language servers and formatters, available only inside Neovim.
    extraPackages = with pkgs; [
      vtsls
    ];

    # Plugins are pinned by flake.lock. Configuration lives in ./neovim/lua.
    plugins = with pkgs.vimPlugins; [
      auto-session
      blink-cmp
      bufferline-nvim
      gitsigns-nvim
      mini-bufremove
      mini-icons
      neo-tree-nvim
      nightfox-nvim
      nvim-lspconfig
      nui-nvim
      plenary-nvim
      statuscol-nvim
      telescope-fzf-native-nvim
      telescope-nvim
      telescope-ui-select-nvim
      which-key-nvim
    ];

    initLua = ''
      require("user")
    '';
  };

  # Symlink outside the Nix store so Lua edits apply without a rebuild.
  xdg.configFile."nvim/lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/modules/home-manager/neovim/lua";
}
