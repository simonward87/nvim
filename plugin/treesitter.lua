local ensure_installed = {
	"arduino",
	"astro",
	"bash",
	"cmake",
	"comment",
	"css",
	"dockerfile",
	"embedded_template",
	"git_config",
	"git_rebase",
	"gitattributes",
	"gitcommit",
	"gitignore",
	"go",
	"gomod",
	"gosum",
	"gowork",
	"graphql",
	"hjson",
	"html",
	"http",
	"javascript",
	"jsdoc",
	"json",
	"json5",
	"make",
	"pem",
	"prisma",
	"proto",
	"python",
	"query",
	"regex",
	"scss",
	"sql",
	"svelte",
	"swift",
	"todotxt",
	"toml",
	"tsx",
	"typescript",
	"vue",
	"zig",
}

local status_ok, configs = pcall(require, "nvim-treesitter.config")
if not status_ok then
	print("Error loading plugin: nvim-treesitter.config")
	return
end

local to_install = vim.iter(ensure_installed)
	:filter(function(parser)
		return not vim.tbl_contains(configs.get_installed(), parser)
	end)
	:totable()

if #to_install > 0 then
	require("nvim-treesitter").install(to_install)
end

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		-- Enable syntax highlighting (safely ignore filetypes without a parser)
		local ok = pcall(vim.treesitter.start, args.buf)
		if not ok then
			return
		end

		-- Enable folding (optional)
		-- vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		-- vim.wo[0][0].foldmethod = "expr"

		-- Enable indentation (optional / experimental)
		vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
