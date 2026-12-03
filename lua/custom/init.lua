require("custom.globals")
require("custom.options")
require("custom.filetypes")
require("custom.keymaps")
require("custom.autocmd")
require("custom.plugins")

if vim.uv.os_uname().sysname == "Darwin" then
	require("custom.lsp")
end

vim.cmd.colorscheme("k-dark")
