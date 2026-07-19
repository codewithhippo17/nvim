return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  enabled = true,
  config = function()
    require("catppuccin").setup({
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = false, -- use Catppuccin backgrounds, not transparent
      term_colors = true,
      integrations = {
        treesitter = true,
        native_lsp = {
          enabled = true,
          virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
          },
          underlines = {
            errors = { "underline" },
            hints = { "underline" },
            warnings = { "underline" },
            information = { "underline" },
          },
          inlay_hints = {
            background = true,
          },
        },
        blink_cmp = true,
        gitsigns = true,
        telescope = true,
        fidget = true,
        which_key = true,
        indent_blankline = {
          enabled = true,
          colored_indent_levels = true,
        },
      },
    })
    -- set colorscheme
    vim.cmd.colorscheme("catppuccin")
  end,
}
