return {
  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = {
      -- keep in sync with terminal's theme backgrounds
      palette = {
        main = { base = "#1c1a2a" },
        dawn = { base = "#ebe2d9" },
      },
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "rose-pine" } },
}
