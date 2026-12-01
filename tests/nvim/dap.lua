local lang = assert(vim.env.DAP_LANG)
local fixtures = {
  python = { file = "dap-smoke.py", line = 2, name = "file" },
  javascript = { file = "dap-smoke.js", line = 1, name = "Launch file" },
  typescript = { file = "dap-smoke.ts", line = 2, name = "Launch file" },
  ruby = { file = "dap-smoke.rb", line = 1, name = "debug current file" },
  java = { file = "java/src/main/java/Main.java", line = 3 },
}
local fixture = assert(fixtures[lang], "Unsupported DAP language: " .. lang)
local file = vim.env.DOTFILES_NVIM_PROJECT .. "/" .. fixture.file

vim.opt.swapfile = false
vim.cmd.edit(file)
local dap = require("dap")
if lang == "java" then
  assert(vim.wait(120000, function()
    return #vim.lsp.get_clients({ name = "jdtls", bufnr = 0 }) > 0 and dap.adapters.java ~= nil
  end, 100), "JDTLS did not initialize the Java adapter")

  local ready = false
  require("jdtls.dap").setup_dap_main_class_configs({
    on_ready = function()
      ready = true
    end,
  })
  assert(vim.wait(60000, function() return ready end, 100), "Java main class discovery timed out")
end

local config
for _, candidate in ipairs(dap.configurations[lang] or {}) do
  if candidate.name == fixture.name or (lang == "java" and candidate.mainClass == "Main") then
    config = vim.deepcopy(candidate)
    break
  end
end
assert(config, "Missing DAP configuration for " .. lang)
if lang ~= "ruby" then
  config.console = "internalConsole"
  if lang == "python" then
    config.justMyCode = false
  end
end
if lang == "typescript" then
  local tsx = config.runtimeExecutable or ""
  assert(tsx:sub(1, 1) == "/" and vim.fn.executable(tsx) == 1, "TypeScript requires an absolute tsx executable")
end

local stopped, terminated = false, false
local output = {}
dap.listeners.after.event_stopped.dap_smoke = function(session, event)
  if event.reason ~= "breakpoint" then
    return
  end
  stopped = true
  vim.schedule(function()
    session:request("continue", { threadId = event.threadId })
  end)
end
dap.listeners.after.event_terminated.dap_smoke = function()
  terminated = true
end
dap.listeners.after.event_exited.dap_smoke = function(_, event)
  terminated = event.exitCode == 0
end
dap.listeners.after.event_output.dap_smoke = function(_, event)
  output[#output + 1] = event.output
end

vim.api.nvim_win_set_cursor(0, { fixture.line, 0 })
dap.set_breakpoint()
dap.run(config)

assert(vim.wait(60000, function() return terminated end, 100),
  "DAP session did not terminate for " .. lang .. "\n" .. table.concat(output))
assert(stopped, "DAP session did not stop at the breakpoint for " .. lang)
print("DAP_SMOKE_OK=" .. lang .. " breakpoint=hit terminated=yes")
