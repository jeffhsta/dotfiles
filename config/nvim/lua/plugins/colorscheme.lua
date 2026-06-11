return {
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    opts = { style = "dark" },
    config = function(_, opts)
      vim.opt.background = "dark"
      require("onedark").setup(opts)
      require("onedark").load()

      vim.api.nvim_create_autocmd("OptionSet", {
        pattern = "background",
        callback = function()
          if vim.v.option_new ~= "dark" then
            vim.opt.background = "dark"
            require("onedark").load()
          end
        end,
      })
    end,
  },
}
