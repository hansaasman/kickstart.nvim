-- Python LSP and tools setup
return {
  -- LSP configuration — opts are merged into init.lua's lspconfig config
  {
    'neovim/nvim-lspconfig',
    opts = {
      servers = {
        pyright = {
          on_init = function(client)
            -- Search for .venv in project tree (handles nested Poetry projects)
            local root = client.config.root_dir or vim.fn.getcwd()
            local venvs = vim.fs.find('.venv', {
              path = root,
              upward = false,
              type = 'directory',
              limit = 1,
            })
            if #venvs > 0 then
              local python = venvs[1] .. '/bin/python'
              if vim.fn.executable(python) == 1 then
                client.config.settings = vim.tbl_deep_extend('force', client.config.settings, {
                  python = { pythonPath = python },
                })
                client.notify('workspace/didChangeConfiguration', { settings = nil })
              end
            end
          end,
          settings = {
            pyright = { disableOrganizeImports = true }, -- Ruff handles imports
            python = {
              analysis = {
                typeCheckingMode = 'basic',
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
        ruff = {}, -- Native Ruff server (replaces deprecated ruff-lsp)
      },
      tools = { 'black' },
    },
  },

  -- Code formatting
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        python = { 'ruff_fix', 'black' },
      },
    },
  },
}
