vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name = ev.data.spec.name
		local kind = ev.data.kind

		if kind == "install" or kind == "update" then
			if name == "LuaSnip" then
				vim.system({ "make", "install_jsregexp" }, { cwd = ev.data.path }):wait()
			end

			if name == "nvim-treesitter" then
				vim.cmd.packadd({ args = { name }, bang = false })
				if vim.fn.exists(":TSUpdate") == 2 then
					vim.cmd("TSUpdate")
				end
			end
		end
	end,
})

vim.keymap.set("n", "<leader>up", function()
	vim.pack.update()
end, { noremap = true, silent = true, desc = "Update plugins via vim.pack" })

local specs = {}

if vim.uv.os_uname().sysname == "Darwin" then
	local plugins = vim.fn.expand("~/Work/projects/plugins/nvim/")
	vim.list_extend(specs, {
		"file://" .. plugins .. "k.nvim", -- Theme

		"https://github.com/b0o/SchemaStore.nvim", -- Schemastore catalog access
		"https://github.com/jay-babu/mason-null-ls.nvim", -- Formatters and linters
		"https://github.com/mason-org/mason-lspconfig.nvim", -- Package manager
		"https://github.com/mason-org/mason.nvim", -- Package manager
		"https://github.com/neovim/nvim-lspconfig", -- Enable LSP
		"https://github.com/nvimtools/none-ls.nvim", -- Formatters and linters
		"https://github.com/sago35/tinygo.vim", -- Tinygo extension
		"https://github.com/tamago324/nlsp-settings.nvim", -- Json lsp config parser
	})
else
	vim.list_extend(specs, {
		"https://github.com/simonward87/k.nvim", -- Theme
	})
end

vim.list_extend(specs, {
	"https://github.com/akinsho/bufferline.nvim", -- List buffers along top
	"https://github.com/catgoose/nvim-colorizer.lua", -- Hex code colourizer
	"https://github.com/hrsh7th/cmp-buffer", -- Buffer completions
	"https://github.com/hrsh7th/cmp-cmdline", -- Cmdline completions
	"https://github.com/hrsh7th/cmp-nvim-lsp", -- LSP completions
	"https://github.com/hrsh7th/cmp-nvim-lua", -- Neovim lua completions
	"https://github.com/hrsh7th/cmp-path", -- Path completions
	"https://github.com/hrsh7th/nvim-cmp", -- Completion
	"https://github.com/JoosepAlviste/nvim-ts-context-commentstring", -- Code commenting
	"https://github.com/L3MON4D3/LuaSnip", -- Snippet engine
	"https://github.com/lukas-reineke/indent-blankline.nvim", -- Indentation guide lines
	"https://github.com/nvim-lua/popup.nvim", -- Popup API
	"https://github.com/nvim-tree/nvim-tree.lua", -- File explorer
	"https://github.com/nvim-tree/nvim-web-devicons", -- Dependency for nvim-tree.lua
	"https://github.com/nvim-treesitter/nvim-treesitter-context", -- Pin code context
	"https://github.com/nvim-treesitter/nvim-treesitter", -- Treesitter configurations
	"https://github.com/rafamadriz/friendly-snippets", -- Snippet library
	"https://github.com/saadparwaiz1/cmp_luasnip", -- Snippet completions
	"https://github.com/simondrake/gomodifytags", -- Manage field tags in structs
	"https://github.com/tpope/vim-capslock", -- Software capslock
	"https://github.com/tpope/vim-fugitive", -- Git wrapper
	"https://github.com/tpope/vim-surround", -- Streamline surroundings workflow
	"https://github.com/windwp/nvim-autopairs", -- Autopairs with cmp and treesitter integration
	"https://github.com/windwp/nvim-ts-autotag", -- Auto-close & auto-rename html tags
})

vim.pack.add({
	"https://github.com/lewis6991/gitsigns.nvim", -- Sign column git info
	"https://github.com/mfussenegger/nvim-dap", -- Debug adapter
	"https://github.com/nvim-lua/plenary.nvim", -- Dependency for telescope.nvim
	"https://github.com/nvim-telescope/telescope.nvim", -- Extendable fuzzy finder
}, { load = false })

vim.pack.add(specs)
