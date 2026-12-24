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

    # plugins = with pkgs.vimPlugins; [
    #   blink-cmp
    #   claudecode-nvim
    #   conform-nvim
    #   diffview-nvim
    #   (nvim-treesitter.withPlugins (p: [
    #     p.bash
    #     p.css
    #     p.diff
    #     p.dockerfile
    #     p.git_config
    #     p.git_rebase
    #     p.gitcommit
    #     p.go
    #     p.gomod
    #     p.gosum
    #     p.html
    #     p.javascript
    #     p.json
    #     p.lua
    #     p.make
    #     p.markdown
    #     p.markdown_inline
    #     p.nix
    #     p.proto
    #     p.query
    #     p.toml
    #     p.tsx
    #     p.typescript
    #     p.vim
    #     p.vimdoc
    #     p.yaml
    #   ]))
    # ];

    initLua = ''
      require("user")
    '';
  };

  # Symlink outside the Nix store so Lua edits apply without a rebuild.
  xdg.configFile."nvim/lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/modules/home-manager/neovim/lua";
}
