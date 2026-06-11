return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = { "NvimTreeToggle", "NvimTreeFindFile", "NvimTreeFocus" },
    init = function()
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = function()
      local api = require("nvim-tree.api")
      return {
        sort = { sorter = "case_sensitive" },
        view = { width = 34, side = "left" },
        renderer = {
          group_empty = true,
          highlight_git = true,
          icons = { show = { git = true, folder = true, file = true } },
        },
        filters = {
          dotfiles = false,
          custom = {
            "^.git$",
            "^node_modules$",
            "^__pycache__$",
            "^.venv$",
            "^_build$",
            "^deps$",
            "^.elixir_ls$",
          },
        },
        git = { enable = true, ignore = false },
        actions = { open_file = { quit_on_open = false, resize_window = true } },
        update_focused_file = { enable = true, update_root = false },
        on_attach = function(bufnr)
          api.config.mappings.default_on_attach(bufnr)
          vim.keymap.set("n", "<leader>e", function()
            api.tree.toggle()
          end, {
            buffer = bufnr,
            nowait = true,
            desc = "Toggle file explorer",
          })
        end,
      }
    end,
  },
}
