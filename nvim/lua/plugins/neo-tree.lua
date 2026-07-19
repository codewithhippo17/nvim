return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        hide_gitignored = true, -- hide files matching .gitignore
        hide_dotfiles = false, -- show dotfiles (unless gitignored)
        hide_hidden = false, -- show hidden files (unless gitignored)
        never_show = { -- always hide these
          ".git",
          ".DS_Store",
          "thumbs.db",
        },
      },
    },
  },
}
