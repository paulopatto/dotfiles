local completed = false
vim.api.nvim_create_autocmd("User", {
  pattern = "LazySync",
  once = true,
  callback = function()
    completed = true
  end,
})
vim.api.nvim_create_autocmd("VimLeavePre", {
  once = true,
  callback = function()
    local has_errors = require("lazy.core.plugin").has_errors
    local errors = {}
    for name, plugin in pairs(require("lazy.core.config").plugins) do
      if has_errors(plugin) then
        errors[#errors + 1] = name
      end
    end
    if not completed or #errors > 0 then
      io.stderr:write("Lazy sync did not complete successfully: " .. table.concat(errors, ", ") .. "\n")
      vim.cmd.cquit()
    end
    print("LAZY_SYNC_OK")
  end,
})
