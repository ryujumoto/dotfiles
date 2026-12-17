-- nightfox with the palette of Ghostty's "Cobalt Next Dark" theme.
-- base = Ghostty palette 0-7, bright = palette 8-15, dim = base shaded by -15%
-- (the same shade nightfox uses). A plain string would replace only base.
require("nightfox").setup({
  palettes = {
    nightfox = {
      black = { base = "#262f37", bright = "#62747f", dim = "#20282f" },
      red = { base = "#f94967", bright = "#e47e8b", dim = "#d43e58" },
      green = { base = "#8cc98f", bright = "#baddbb", dim = "#77ab7a" },
      yellow = { base = "#ffc64c", bright = "#ffdc91", dim = "#d9a841" },
      blue = { base = "#409dd4", bright = "#7ac0eb", dim = "#3685b4" },
      magenta = { base = "#cba3c7", bright = "#f3ccef", dim = "#ad8ba9" },
      cyan = { base = "#37b5b4", bright = "#84e4e3", dim = "#2f9a99" },
      white = { base = "#d7deea", bright = "#ffffff", dim = "#b7bdc7" },

      comment = "#62747f",

      bg0 = "#071419", -- Dark bg (status line and float)
      bg1 = "#0b1c24", -- Default bg (Ghostty background)
      bg2 = "#12262f", -- Lighter bg (colorcolumn, folds)
      bg3 = "#1a313c", -- Lighter bg (cursor line)
      bg4 = "#2a4552", -- Conceal, border fg

      fg0 = "#e6ebf2", -- Lighter fg
      fg1 = "#d7deea", -- Default fg (Ghostty foreground)
      fg2 = "#aab4c3", -- Darker fg (status line)
      fg3 = "#4a5d68", -- Darker fg (line numbers, fold column)

      sel0 = "#1d3a47", -- Popup bg, visual selection bg
      sel1 = "#2b5466", -- Popup sel bg, search bg
    },
  },
})

vim.cmd.colorscheme("nightfox")
