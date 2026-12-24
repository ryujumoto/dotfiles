local map = vim.keymap.set

-- Icons (Nerd Font), also served to plugins that expect nvim-web-devicons
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- Close buffers without collapsing the window layout
require("mini.bufremove").setup()

-- Buffer tabs along the top
require("bufferline").setup({
  options = {
    close_command = function(bufnr)
      MiniBufremove.delete(bufnr)
    end,
    diagnostics = "nvim_lsp",
    show_buffer_close_icons = false,
    always_show_bufferline = true,
    -- Keep tabs from sitting above the file explorer sidebar
    offsets = {
      { filetype = "neo-tree", text = "Explorer", highlight = "Directory", separator = true },
    },
  },
})
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
map("n", "<leader>bd", function()
  MiniBufremove.delete()
end, { desc = "Close buffer" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", { desc = "Close other buffers" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<CR>", { desc = "Pin buffer" })
map("n", "<leader>bj", "<cmd>BufferLinePick<CR>", { desc = "Jump to buffer" })
map("n", "<leader>b[", "<cmd>BufferLineMovePrev<CR>", { desc = "Move buffer left" })
map("n", "<leader>b]", "<cmd>BufferLineMoveNext<CR>", { desc = "Move buffer right" })
for i = 1, 9 do
  map("n", "<leader>" .. i, "<cmd>BufferLineGoToBuffer " .. i .. "<CR>", { desc = "Go to buffer " .. i })
end

-- File explorer sidebar
require("neo-tree").setup({
  filesystem = {
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      never_show = { ".git", ".DS_Store" },
    },
  },
})
map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })

-- Sessions: save open buffers per directory on exit, restore on plain `nvim`
require("auto-session").setup({
  suppressed_dirs = { "~/", "~/Downloads", "/" },
  -- A restored neo-tree window comes back empty, so leave it out
  pre_save_cmds = { "Neotree close" },
})
map("n", "<leader>sr", "<cmd>AutoSession search<CR>", { desc = "Find session" })
map("n", "<leader>sd", "<cmd>AutoSession delete<CR>", { desc = "Delete session for cwd" })

-- Keymap hints
local wk = require("which-key")
wk.setup({})
wk.add({
--   { "<leader>a", group = "AI (Claude Code)" },
  { "<leader>b", group = "Buffer" },
  { "<leader>f", group = "Find" },
  -- { "<leader>g", group = "Git" },
  { "<leader>h", group = "Hunk" },
  { "<leader>s", group = "Session" },
})

-- Fuzzy finder: telescope with fzf's sorting algorithm
local telescope = require("telescope")
telescope.setup({
  defaults = {
    sorting_strategy = "ascending",
    layout_config = { prompt_position = "top" },
  },
  pickers = {
    buffers = {
      sort_mru = true,
      ignore_current_buffer = true,
    },
    find_files = {
      find_command = {
        "fd", "--type", "f", "--type", "l", "--hidden", "--color", "never",
        "--exclude", ".git",
      },
    },
  },
})
telescope.load_extension("fzf")
telescope.load_extension("ui-select")

local tb = require("telescope.builtin")
map("n", "<leader><leader>", tb.find_files, { desc = "Find files" })
map("n", "<leader>ff", tb.find_files, { desc = "Find files" })
map("n", "<leader>fg", tb.live_grep, { desc = "Grep in project" })
map("n", "<leader>fw", tb.grep_string, { desc = "Grep word under cursor" })
map("n", "<leader>fb", tb.buffers, { desc = "Find buffers" })
map("n", "<leader>fo", tb.oldfiles, { desc = "Find recent files" })
-- map("n", "<leader>fd", tb.diagnostics, { desc = "Find diagnostics" })
-- map("n", "<leader>fs", tb.lsp_document_symbols, { desc = "Find symbols in file" })
map("n", "<leader>fr", tb.resume, { desc = "Resume last search" })
map("n", "<leader>fh", tb.help_tags, { desc = "Find help" })
map("n", "<leader>gs", tb.git_status, { desc = "Git changed files" })
map("n", "grr", tb.lsp_references, { desc = "References" })

-- Git: hunks in the sign column
require("gitsigns").setup({
  on_attach = function(bufnr)
    local gs = require("gitsigns")

    local function bmap(mode, lhs, rhs, desc)
      map(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    bmap("n", "]h", function()
      gs.nav_hunk("next")
    end, "Next hunk")
    bmap("n", "[h", function()
      gs.nav_hunk("prev")
    end, "Previous hunk")
    bmap("n", "<leader>hp", gs.preview_hunk_inline, "Preview hunk")
    bmap("n", "<leader>hb", gs.blame_line, "Blame line")
  end,
})

-- Status column: diagnostics | line number | git hunk bar.
local scb = require("statuscol.builtin")
require("statuscol").setup({
  ft_ignore = { "neo-tree" },
  segments = {
    { sign = { namespace = { "diagnostic" }, maxwidth = 1, colwidth = 2, auto = true } },
    { text = { scb.lnumfunc } },
    { sign = { namespace = { "gitsigns" }, maxwidth = 1, colwidth = 1, wrap = true } },
    { text = { " " } },
  },
})

-- -- Git: review everything an agent changed
-- require("diffview").setup({})
-- map("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Diff working tree" })
-- map("n", "<leader>gm", "<cmd>DiffviewOpen origin/HEAD...HEAD<CR>", { desc = "Diff branch vs default" })
-- map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "File history" })
-- map("n", "<leader>gq", "<cmd>DiffviewClose<CR>", { desc = "Close diff" })
-- map("n", "<leader>gg", function()
--   vim.cmd("tabnew | terminal lazygit")
--   vim.cmd("startinsert")
-- end, { desc = "lazygit" })

-- -- Completion
-- require("blink.cmp").setup({
--   keymap = { preset = "default" },
--   completion = { documentation = { auto_show = true } },
--   signature = { enabled = true },
-- })

-- -- Formatting on save. Filetypes not listed fall back to the language server.
-- require("conform").setup({
--   formatters_by_ft = {
--     go = { "goimports" },
--     lua = { "stylua" },
--     nix = { "nixfmt" },
--     proto = { "buf" },
--   },
--   format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
-- })
-- map({ "n", "v" }, "<leader>cf", function()
--   require("conform").format({ lsp_format = "fallback" })
-- end, { desc = "Format" })

-- -- Claude Code IDE integration. Run `claude` in another Ghostty split, then `/ide`.
-- require("claudecode").setup({
--   terminal = { provider = "none" },
-- })
-- map("v", "<leader>as", "<cmd>ClaudeCodeSend<CR>", { desc = "Send selection" })
-- map("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<CR>", { desc = "Add buffer" })
-- map("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<CR>", { desc = "Accept diff" })
-- map("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<CR>", { desc = "Deny diff" })
