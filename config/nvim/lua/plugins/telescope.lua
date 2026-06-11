local package_globs = {
  "!**/node_modules/*",
  "!**/dist/*",
  "!**/build/*",
  "!**/.next/*",
  "!**/.nuxt/*",
  "!**/.svelte-kit/*",
  "!**/.turbo/*",
  "!**/coverage/*",
  "!**/__pycache__/*",
  "!**/.venv/*",
  "!**/venv/*",
  "!**/env/*",
  "!**/.mypy_cache/*",
  "!**/.pytest_cache/*",
  "!**/*.egg-info/*",
  "!**/deps/*",
  "!**/_build/*",
  "!**/.elixir_ls/*",
  "!**/.git/*",
  "!**/.DS_Store",
}

local file_ignore_patterns = {
  "node_modules/",
  "dist/",
  "build/",
  "%.next/",
  "%.nuxt/",
  "%.svelte%-kit/",
  "%.turbo/",
  "coverage/",
  "__pycache__/",
  "%.venv/",
  "^venv/",
  "^env/",
  "%.mypy_cache/",
  "%.pytest_cache/",
  "%.egg%-info/",
  "^deps/",
  "_build/",
  "%.elixir_ls/",
  "%.git/",
  "%.lock$",
  "package%-lock%.json$",
  "yarn%.lock$",
  "pnpm%-lock%.yaml$",
  "mix%.lock$",
  "poetry%.lock$",
}

return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        cond = function()
          return vim.fn.executable("make") == 1
        end,
      },
    },
    cmd = "Telescope",
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")

      local vimgrep_args = {
        "rg",
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
        "--hidden",
      }
      for _, g in ipairs(package_globs) do
        table.insert(vimgrep_args, "--glob")
        table.insert(vimgrep_args, g)
      end

      local find_args = { "rg", "--files", "--hidden", "--color=never" }
      for _, g in ipairs(package_globs) do
        table.insert(find_args, "--glob")
        table.insert(find_args, g)
      end

      telescope.setup({
        defaults = {
          vimgrep_arguments = vimgrep_args,
          file_ignore_patterns = file_ignore_patterns,
          path_display = { "smart" },
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<esc>"] = actions.close,
              ["<C-t>"] = actions.select_tab,
            },
          },
        },
        pickers = {
          find_files = { find_command = find_args },
        },
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
      })

      pcall(telescope.load_extension, "fzf")
    end,
  },
}
