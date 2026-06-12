return {
  {
    "akinsho/flutter-tools.nvim",
    ft = { "dart" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      flutter_lookup_cmd = "asdf where flutter",
      lsp = {
        color = { enabled = true, background = false, virtual_text = true },
      },
      widget_guides = { enabled = true },
      dev_log = { enabled = true, open_cmd = "tabedit" },
    },
    keys = {
      { "<leader>Fr", "<cmd>FlutterRun<CR>", desc = "Flutter: run" },
      { "<leader>Fl", "<cmd>FlutterReload<CR>", desc = "Flutter: hot reload" },
      { "<leader>FR", "<cmd>FlutterRestart<CR>", desc = "Flutter: hot restart" },
      { "<leader>Fq", "<cmd>FlutterQuit<CR>", desc = "Flutter: quit" },
      { "<leader>Fd", "<cmd>FlutterDevices<CR>", desc = "Flutter: pick device" },
      { "<leader>Fe", "<cmd>FlutterEmulators<CR>", desc = "Flutter: pick emulator" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<CR>", desc = "Flutter: widget outline" },
      { "<leader>FL", "<cmd>FlutterLogToggle<CR>", desc = "Flutter: toggle dev log" },
    },
  },
}
