local exclude = {
  "node_modules",
  "deps",
  "_build",
  "vendor",
  "build",
  "dist",
  "coverage",
  ".next",
  ".nuxt",
  ".svelte-kit",
  ".venv",
  "venv",
  "__pycache__",
  ".mypy_cache",
  ".pytest_cache",
  ".ruff_cache",
  ".tox",
  "target",
  ".gradle",
  "obj",
  "Pods",
  "DerivedData",
  ".dart_tool",
  "CMakeFiles",
}

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- Skip Git ignore rules so local folders like ai are searchable.
          -- Ripgrep still respects .ignore and .rgignore.
          files = { cmd = "rg", args = { "--no-ignore-vcs" }, exclude = exclude },
          grep = { args = { "--no-ignore-vcs" }, exclude = exclude },
          grep_word = { args = { "--word-regexp", "--no-ignore-vcs" }, exclude = exclude },
        },
      },
    },
  },
}
