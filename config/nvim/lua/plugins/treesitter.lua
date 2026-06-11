local parsers = {
  "elixir",
  "eex",
  "heex",
  "python",
  "ruby",
  "javascript",
  "typescript",
  "tsx",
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
