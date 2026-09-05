return {
  -- Completely disable markdownlint in nvim-lint
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      -- Set markdown linters to an empty table
      opts.linters_by_ft.markdown = {}
      opts.linters_by_ft.markdown_inline = {}
    end,
  },
  
  -- Also disable it if it's being provided by none-ls (null-ls)
  {
    "nvimtools/none-ls.nvim",
    optional = true,
    opts = function(_, opts)
      if type(opts.sources) == "table" then
        local builtin = require("null-ls.builtins")
        -- Filter out markdownlint
        opts.sources = vim.tbl_filter(function(source)
          return source.name ~= "markdownlint" and source.name ~= "markdownlint_cli2"
        end, opts.sources)
      end
    end,
  }
}
