local group = vim.api.nvim_create_augroup("user", { clear = true })

-- Pick up edits that coding agents make on disk.
local function checktime()
  if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
    vim.cmd("checktime")
  end
end

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI", "TermLeave" }, {
  group = group,
  callback = checktime,
})

-- Also poll, so a buffer left open in another pane stays current.
local timer = assert(vim.uv.new_timer())
timer:start(1000, 1000, vim.schedule_wrap(checktime))

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = group,
  callback = function(ev)
    vim.notify("Reloaded " .. vim.fn.fnamemodify(ev.file, ":~:."), vim.log.levels.INFO)
  end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Tree-sitter highlighting for every filetype with an installed parser.
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})


-- -- Reload files that agents change on disk (see autocmds.lua).
vim.opt.autoread = true
