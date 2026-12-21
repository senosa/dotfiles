-- 行番号
vim.opt.number = true
vim.opt.relativenumber = true
-- インデント
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
-- 検索
vim.opt.ignorecase = true
vim.opt.smartcase = true
-- クリップボード
vim.opt.clipboard = "unnamedplus"
-- リーダーキー
vim.g.mapleader = " "

-- 今いないウィンドウの背景を暗くする
local function dim_inactive()
  vim.api.nvim_set_hl(0, "NormalNC", { bg = "#000004" })
end
dim_inactive()
vim.api.nvim_create_autocmd("ColorScheme", { callback = dim_inactive })

-- 分割方向をLazyVimに合わせる
vim.opt.splitbelow = true
vim.opt.splitright = true

