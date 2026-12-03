local function load_telescope()
  vim.cmd.packadd("plenary.nvim")
  vim.cmd.packadd("telescope.nvim")
  require("telescope").setup({})
end

vim.keymap.set("n", "<leader>f", function()
  load_telescope()
  require("telescope.builtin").find_files()
end, { desc = "Find files", noremap = true, silent = true })

vim.keymap.set("n", "<leader>h", function()
  load_telescope()
  require("telescope.builtin").help_tags()
end, { desc = "Help tags", noremap = true, silent = true })

vim.keymap.set("n", "<leader>m", function()
  load_telescope()
  require("telescope.builtin").keymaps()
end, { desc = "Keymaps", noremap = true, silent = true })

vim.keymap.set("n", "<C-t>", function()
  load_telescope()
  require("telescope.builtin").live_grep()
end, { desc = "Live grep", noremap = true, silent = true })

local actions = require("telescope.actions")

local opts = {
	defaults = {
		mappings = {
			i = {
				["<esc>"] = actions.close,
				["<C-u>"] = false,
				["<C-y>"] = actions.file_edit,
			},
		},
		path_display = { "smart" },
		prompt_prefix = " ",
		selection_caret = "  ",
	},
}

-- Apply ivy theme to defaults
-- https://github.com/nvim-telescope/telescope.nvim?tab=readme-ov-file#themes
local get_ivy_ok, theme_opts = pcall(require("telescope.themes").get_ivy, opts)
if get_ivy_ok then
	opts.defaults = vim.tbl_deep_extend("force", theme_opts, opts)
else
	print("Error loading function: telescope.themes.get_ivy")
end

local telescope_ok, telescope = pcall(require, "telescope")
if not telescope_ok then
	print("Error loading plugin: telescope")
	return
end

telescope.setup(opts)
