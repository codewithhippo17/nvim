-- Fix LSP/formatter tools for NixOS compatibility
-- NixOS cannot run dynamically linked executables from Mason
-- (see: https://nix.dev/permalink/stub-ld)
-- Use system-provided tools instead.
-- Tools that crash on NixOS (stub-ld: dynamically linked binaries)
-- https://nix.dev/permalink/stub-ld
local nixos_incompatible = {
  "lua-language-server",
  "marksman",
  "clangd",
  "stylua",
  "helm-ls",
}

return {
  -- Mason: disable automatic_enable (LazyVim manages LSP setup),
  -- and filter ensure_installed to remove crashing tools
  {
    "williamboman/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.automatic_enable = false
    end,
  },
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(tool)
        return not vim.tbl_contains(nixos_incompatible, tool)
      end, opts.ensure_installed or {})
    end,
  },

  -- Fix lspconfig — force NixOS system binaries for tools that Mason can't run
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          mason = false,
          cmd = { "/run/current-system/sw/bin/lua-language-server" },
        },
        marksman = {
          mason = false,
          cmd = { "/run/current-system/sw/bin/marksman" },
        },
        clangd = {
          mason = false,
          cmd = { "/run/current-system/sw/bin/clangd" },
        },
      },
    },
  },

  -- Suppress harmless "Policy watcher" warning from copilot on NixOS
  {
    "neovim/nvim-lspconfig",
    init = function()
      local orig = vim.lsp.handlers["window/showMessage"]
      vim.lsp.handlers["window/showMessage"] = function(err, method, params, client_id)
        if params and params.message and params.message:match("Policy watcher not available") then
          return
        end
        orig(err, method, params, client_id)
      end
    end,
  },

  -- Force markdownlint-cli2 to use our config file
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      local md_config = vim.fn.expand("~/.markdownlint-cli2.yaml")
      opts.linters = vim.tbl_deep_extend("force", opts.linters or {}, {
        markdownlint_cli2 = {
          args = { "--config", md_config },
        },
      })
    end,
  },

  -- Force conform.nvim to use NixOS system binaries for formatters
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters = opts.formatters or {}
      opts.formatters.stylua = {
        command = "/run/current-system/sw/bin/stylua",
      }
    end,
  },
}
