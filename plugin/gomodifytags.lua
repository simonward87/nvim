vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  once = true,
  callback = function()
    vim.cmd.packadd("gomodifytags")
	-- require("gomodifytags").setup()
  end,
})
