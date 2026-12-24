vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.laststatus = 2

-- FaustZero.One: let st's void show through, dark bar, red mode block
vim.api.nvim_set_hl(0, "Normal",       { fg = "#d0d0d0", bg = "NONE" })
vim.api.nvim_set_hl(0, "StatusLine",   { fg = "#eeeeee", bg = "#111111" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#8a857a", bg = "#111111" })
vim.api.nvim_set_hl(0, "ModeRed",      { fg = "#000000", bg = "#ff0011", bold = true })

-- Syntax: red keywords, tan literals, warm grey types, dim punctuation.
-- Too loud? Set Statement, StorageClass, Structure and PreProc to { fg = "#eeeeee", bold = true }.
for group, hl in pairs({
	Statement    = { fg = "#ff0011" },
	StorageClass = { fg = "#ff0011" },
	Structure    = { fg = "#ff0011" },
	PreProc      = { fg = "#ff0011" },
	Macro        = { fg = "#b8b8a8" },
	String       = { fg = "#ccb490" },
	Constant     = { fg = "#ccb490" },
	Type         = { fg = "#9c9c90" },
	Special      = { fg = "#b8b8a8" },
	Function     = { fg = "#eeeeee" },
	Identifier   = { fg = "#d0d0d0" },
	["@variable"] = { fg = "#d0d0d0" },
	Operator     = { fg = "#606060" },
	Delimiter    = { fg = "#606060" },
	Comment      = { fg = "#706c64" },
	LineNr       = { fg = "#606060" },
	Visual       = { fg = "#eeeeee", bg = "#660007" },
	Search       = { fg = "#eeeeee", bg = "#660007" },
	CurSearch    = { fg = "#000000", bg = "#ff0011" },
	IncSearch    = { fg = "#000000", bg = "#ff0011" },
}) do
	vim.api.nvim_set_hl(0, group, hl)
end

local m = { n="NORMAL", i="INSERT", v="VISUAL", V="V-LINE", ["\22"]="V-BLOCK", R="REPLACE", c="CMD", t="TERM" }
function _G.fz_mode() return m[vim.fn.mode()] or vim.fn.mode() end
vim.opt.statusline = "%#ModeRed# %{v:lua.fz_mode()} %* %f%=Ln %l, Col %c "
