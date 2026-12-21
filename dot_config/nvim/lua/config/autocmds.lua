-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 今いないウィンドウの背景を暗くする
local function dim_inactive()
  vim.api.nvim_set_hl(0, "NormalNC", { bg = "#101018" })
end
dim_inactive()
vim.api.nvim_create_autocmd("ColorScheme", { callback = dim_inactive })
