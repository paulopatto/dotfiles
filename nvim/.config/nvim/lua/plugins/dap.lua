return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      local tsx = vim.fn.expand("~/.local/share/mise/installs/npm-tsx/latest/node_modules/.bin/tsx")
      if vim.fn.executable(tsx) == 0 then
        tsx = vim.fn.exepath("tsx")
      end

      for _, filetype in ipairs({ "typescript", "typescriptreact" }) do
        for _, config in ipairs(dap.configurations[filetype] or {}) do
          if config.type == "pwa-node" and config.request == "launch" then
            config.runtimeExecutable = tsx
          end
        end
      end
    end,
  },
}
