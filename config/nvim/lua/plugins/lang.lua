return {
  -- Extra treesitter parsers for the Elixir/Phoenix stack
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "eex", "heex", "surface", "javascript", "typescript", "tsx", "python", "lua", "bash" },
    },
  },
}
