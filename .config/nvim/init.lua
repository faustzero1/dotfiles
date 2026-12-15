vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.laststatus = 2

-- FaustZero.One: let st's void show through, dark bar, red mode block
vim.api.nvim_set_hl(0, "Normal",       { fg = "#d0d0d0", bg = "NONE" })
vim.api.nvim_set_hl(0, "StatusLine",   { fg = "#eeeeee", bg = "#111111" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#8a8a8a", bg = "#111111" })
vim.api.nvim_set_hl(0, "ModeRed",      { fg = "#000000", bg = "#ff0011", bold = true })

local m = { n="NORMAL", i="INSERT", v="VISUAL", V="V-LINE", ["\22"]="V-BLOCK", R="REPLACE", c="CMD", t="TERM" }
function _G.fz_mode() return m[vim.fn.mode()] or vim.fn.mode() end
vim.opt.statusline = "%#ModeRed# %{v:lua.fz_mode()} %* %f%=Ln %l, Col %c "
