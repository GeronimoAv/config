-- Ajustes para LaTeX equivalentes a .vscode/settings.json (proyecto CV)
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.colorcolumn = "85"

vim.opt_local.expandtab = true
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

-- No reformatear el CV automáticamente al guardar
vim.b.autoformat = false

-- Para que <leader>us active el corrector ortográfico en español
vim.opt_local.spelllang = "es"
