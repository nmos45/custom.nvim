-- External command-line language servers.
--
-- These are not managed by Mason (no registry entry) and therefore must not be
-- added to the `servers` table in lua/custom/plugins/lsp.lua. Each entry points
-- at a module that only registers the server with vim.lsp.config/vim.lsp.enable.
local M = {}

local servers = {
  {
    module = 'custom.lsp.external.opp_lsp',
    bin = 'opp_lsp',
    -- Optional portable install location, e.g. if you install with:
    --   npm install --prefix ~/.local/share/nvim/opp-tools @omnetpp/opp-tools
    local_bin = vim.fn.stdpath 'data' .. '/opp-tools/node_modules/.bin/opp_lsp',
    install = 'npm install -g @omnetpp/opp-tools',
  },
  -- Add future external CLI servers here explicitly.
}

local function resolve_bin(server)
  local path = vim.fn.exepath(server.bin)
  if path ~= '' then
    return path
  end

  if server.local_bin and vim.fn.executable(server.local_bin) == 1 then
    return server.local_bin
  end

  return nil
end

function M.setup(capabilities)
  for _, server in ipairs(servers) do
    local bin = resolve_bin(server)
    if bin then
      require(server.module).setup(capabilities, bin)
    else
      vim.notify(
        string.format('%s not found. Install with: %s', server.bin, server.install),
        vim.log.levels.WARN
      )
    end
  end
end

return M
