require("lazy").load({ plugins = { "avante.nvim" } })
local provider = vim.deepcopy(require("avante.config").acp_providers.opencode)
local chunks = {}
provider.env = vim.tbl_extend("force", provider.env, {
  XDG_CONFIG_HOME = vim.env.DOTFILES_OPENCODE_CONFIG_HOME,
  XDG_DATA_HOME = vim.env.DOTFILES_OPENCODE_DATA_HOME,
  XDG_STATE_HOME = vim.env.DOTFILES_OPENCODE_STATE_HOME,
  XDG_CACHE_HOME = vim.env.DOTFILES_OPENCODE_CACHE_HOME,
})
provider.handlers = {
  on_session_update = function(update)
    if update.sessionUpdate == "agent_message_chunk" and update.content.type == "text" then
      chunks[#chunks + 1] = update.content.text
    end
  end,
  on_request_permission = function(_, _, callback)
    callback(nil)
  end,
}
local client = require("avante.libs.acp_client"):new(provider)
local finished, failure, result
local function finish(stage, err)
  failure = err and (stage .. ": " .. vim.inspect(err))
  finished = true
end

client:connect(function(err)
  if err then return finish("connect", err) end
  print("ACP_CONNECT_OK")
  client:create_session(vim.fn.getcwd(), {}, function(session_id, session_err)
    if not session_id then return finish("session", session_err or "missing session ID") end
    print("ACP_SESSION_OK")
    client:send_prompt(session_id, { { type = "text", text = "Responda apenas OK" } }, function(response, prompt_err)
      result = response
      finish("prompt", prompt_err)
    end)
  end)
end)

local completed = vim.wait(180000, function() return finished end, 100)
client:force_stop()
assert(completed, "ACP smoke timed out")
assert(not failure, failure)
assert(result and result.stopReason == "end_turn", "ACP prompt did not complete")
assert(vim.trim(table.concat(chunks)) == "OK", "ACP prompt did not return OK")
print("ACP_PROMPT_OK stopReason=end_turn")
