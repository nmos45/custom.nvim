-- OMNeT++ NED/MSG/INI language server (official opp_lsp from omnetpp/omnetpp-vscode).
local M = {}

function M.setup(capabilities, bin)
  -- `INET_DIR` is optional; the fallback matches this machine's layout.
  local inet_dir = vim.env.INET_DIR or vim.fn.expand '~/Desktop/omnet/inet'

  vim.lsp.config('opp_lsp', {
    cmd = { bin },
    filetypes = { 'ned', 'omnetpp-msg', 'dosini' },
    -- `.project` and `omnetpp.ini` make this work in the assignment project,
    -- which does not have `.nedfolders`, `package.ned`, or `.git`.
    root_markers = { '.nedfolders', 'package.ned', '.project', 'omnetpp.ini', '.git' },
    init_options = {
      nedPath = inet_dir .. '/src',
      diagnostics = { scope = 'workspace' },
    },
    capabilities = capabilities,
  })

  vim.lsp.enable 'opp_lsp'
end

return M
