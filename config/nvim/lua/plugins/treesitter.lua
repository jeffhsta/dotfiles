local parsers = {
  "elixir",
  "eex",
  "heex",
  "python",
  "ruby",
  "javascript",
  "typescript",
  "tsx",
  "dart",
  "html",
  "css",
  "json",
  "yaml",
  "toml",
  "markdown",
  "markdown_inline",
  "lua",
  "vim",
  "vimdoc",
  "bash",
  "regex",
  "gitcommit",
  "gitignore",
  "dockerfile",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install(parsers):wait(300000)

      -- Compat shims for telescope's previewer, which still calls the legacy
      -- `nvim-treesitter.parsers` / `.configs` APIs that the `main` branch removed.
      -- We expose `ft_to_lang`, and stub `configs.is_enabled` to false so the
      -- previewer falls back to regex syntax (still highlighted, no crash).
      local ok_parsers, parsers_mod = pcall(require, "nvim-treesitter.parsers")
      if ok_parsers and type(parsers_mod) == "table" and not parsers_mod.ft_to_lang then
        parsers_mod.ft_to_lang = function(ft)
          return vim.treesitter.language.get_lang(ft) or ft
        end
      end
      package.loaded["nvim-treesitter.configs"] = package.loaded["nvim-treesitter.configs"]
        or {
          is_enabled = function() return false end,
          get_module = function() return {} end,
        }

      local ft_to_parser = {
        eex = "eex",
        heex = "heex",
        elixir = "elixir",
        python = "python",
        ruby = "ruby",
        javascript = "javascript",
        typescript = "typescript",
        typescriptreact = "tsx",
        javascriptreact = "javascript",
        dart = "dart",
        html = "html",
        css = "css",
        json = "json",
        yaml = "yaml",
        toml = "toml",
        markdown = "markdown",
        lua = "lua",
        vim = "vim",
        help = "vimdoc",
        sh = "bash",
        bash = "bash",
        gitcommit = "gitcommit",
        gitignore = "gitignore",
        dockerfile = "dockerfile",
      }

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
        callback = function(args)
          local lang = ft_to_parser[vim.bo[args.buf].filetype]
          if lang and pcall(vim.treesitter.start, args.buf, lang) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
