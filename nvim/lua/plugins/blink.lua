return {
  {
    "saghen/blink.cmp",
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {
      cmdline = {
        enabled = true,
        keymap = {
          preset = "cmdline",
        },
        sources = {
          -- "cmdline" provides command-name completion (like :e, :w)
          -- "buffer" provides buffer content completion in commands
          "cmdline",
        },
        completion = {
          menu = {
            auto_show = true,
          },
        },
      },
    },
  },
}
