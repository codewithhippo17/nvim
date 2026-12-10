return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      if not opts.servers then
        opts.servers = {}
      end
      opts.servers.gopls = {
        cmd_env = {
          PATH = vim.fn.expand("~/go/pkg/mod/golang.org/toolchain@v0.0.1-go1.26.11.linux-amd64/bin")
            .. ":"
            .. vim.env.PATH,
        },
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
            },
            staticcheck = true,
            usePlaceholders = true,
            completeUnimported = true, -- This enables auto-import
            gofumpt = true,
          },
        },
      }
      return opts
    end,
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      local toolchain_bin = vim.fn.expand("~/go/pkg/mod/golang.org/toolchain@v0.0.1-go1.26.11.linux-amd64/bin")
      local lint = require("lint")
      local golangcilint = lint.linters.golangcilint

      if golangcilint then
        golangcilint.cmd = "golangci-lint"
        golangcilint.ignore_exitcode = true
        golangcilint.args = {
          "run",
          "--output.text.path=",
          "--output.json.path=stdout",
          "--issues-exit-code=0",
          function()
            return vim.fn.expand("%:p:h") .. "/..."
          end,
        }
        golangcilint.env = {
          PATH = toolchain_bin .. ":" .. (vim.env.PATH or ""),
        }
        golangcilint.parser = function(output, bufnr)
          if not output or output == "" then
            return {}
          end
          local ok, decoded = pcall(vim.json.decode, output)
          if not ok or not decoded or not decoded.Issues then
            return {}
          end
          local diagnostics = {}
          local current_bufname = vim.api.nvim_buf_get_name(bufnr)
          for _, issue in ipairs(decoded.Issues) do
            local issue_path = issue.Pos and issue.Pos.Filename
            if issue_path and (issue_path == current_bufname or vim.fs.basename(issue_path) == vim.fs.basename(current_bufname)) then
              table.insert(diagnostics, {
                lnum = (issue.Pos.Line or 1) - 1,
                col = (issue.Pos.Column or 1) - 1,
                end_lnum = (issue.Pos.Line or 1) - 1,
                end_col = (issue.Pos.Column or 1) - 1,
                severity = vim.diagnostic.severity.WARN,
                message = string.format("[%s] %s", issue.FromLinter or "linter", issue.Text or ""),
                source = "golangci-lint",
              })
            end
          end
          return diagnostics
        end
      end

      return opts
    end,
  },
}
