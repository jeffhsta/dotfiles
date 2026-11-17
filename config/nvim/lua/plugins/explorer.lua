return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = true, -- show dotfiles/gitignored dimmed instead of hiding them
          hide_dotfiles = false,
          never_show = { ".git", ".DS_Store" },
        },
        follow_current_file = { enabled = true },
      },
      window = { width = 35 },
    },
  },
}
