local dap_loaded = false
local function ensure_dap()
  if dap_loaded then return end
  dap_loaded = true
  vim.cmd.packadd("nvim-dap")

  -- Adapter/configuration setup goes here
end

vim.keymap.set("n", "<F5>", function()
  ensure_dap()
  require("dap").continue()
end, { desc = "DAP Continue" })

vim.keymap.set("n", "<leader>b", function()
  ensure_dap()
  require("dap").toggle_breakpoint()
end, { desc = "DAP Toggle Breakpoint" })
