return {
  {
    "folke/snacks.nvim",
    opts = {
      explorer = {
        replace_netrw = false, -- don't auto-open the tree on startup for a directory
      },
      picker = {
        sources = {
          explorer = {
            -- show dotfiles and gitignored files
            hidden = true,
            ignored = true,
            jump = { close = true }, -- hide the tree after selecting a file
            win = {
              list = {
                keys = {
                  ["<Down>"] = "list_scroll_down",
                  ["<Up>"] = "list_scroll_up",
                },
              },
            },
          },
        },
      },
    },
  },
  {
    "folke/snacks.nvim",
    -- make the start screen's Find File do exactly what <leader>ff does (project root, hidden files)
    opts = function(_, opts)
      for _, item in ipairs(opts.dashboard.preset.keys) do
        if item.key == "f" then
          item.action = "<leader>ff"
        end
      end
    end,
  },
}
