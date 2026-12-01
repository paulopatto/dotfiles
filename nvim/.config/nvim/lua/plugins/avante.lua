local opencode = vim.fn.exepath("opencode")
if opencode == "" then
  opencode = vim.fn.expand("~/.local/share/mise/shims/opencode")
end

return {
  {
    "yetone/avante.nvim",
    dependencies = {
      { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
    },
    opts = function(_, opts)
      opts.provider = "opencode"
      opts.mode = "agentic"
      opts.acp_providers = opts.acp_providers or {}
      opts.acp_providers.opencode = {
        command = opencode,
        args = { "acp" },
        env = {
          PATH = vim.env.PATH,
          HOME = vim.env.HOME,
          OPENCODE_CONFIG_CONTENT = vim.json.encode({
            model = "opencode-go/deepseek-v4.1-flash",
          }),
        },
      }
      return opts
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      for _, package in ipairs({
        "debugpy",
        "js-debug-adapter",
        "java-debug-adapter",
        "java-test",
        "jdtls",
      }) do
        if not vim.tbl_contains(opts.ensure_installed, package) then
          table.insert(opts.ensure_installed, package)
        end
      end
      return opts
    end,
  },
}
