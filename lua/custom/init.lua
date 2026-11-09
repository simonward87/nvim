require("custom.globals")
require("custom.options")
require("custom.filetypes")
require("custom.keymaps")
require("custom.autocmd")
require("custom.experimental")
require("custom.pckr")

if vim.uv.os_uname().sysname == "Darwin" then
	require("custom.lsp")
end

vim.cmd.colorscheme("k-day")
