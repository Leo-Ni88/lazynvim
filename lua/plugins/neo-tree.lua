return {
  "nvim-neo-tree/neo-tree.nvim",
    enabled = true,
  opts = {
    close_if_last_window = true,
    enable_git_status = false,
    enable_diagnostics = false,
    filtered_items = {
      visible = false, -- when true, they will just be displayed differently than normal items
      hide_dotfiles = false,
      hide_gitignored = false,
      hide_hidden = false, -- only works on Windows for hidden files/directories
      hide_by_name = {
        "thumbs.db",
        --"node_modules",
      },
      hide_by_pattern = {
        --"*.meta",
        --"*/src/*/tsconfig.json",
      },
      always_show = { -- remains visible even if other settings would normally hide it
        ".gitignored",
        ".repo",
      },
      always_show_by_pattern = { -- uses glob style patterns
        --".env*",
      },
      never_show = { -- remains hidden even if visible is toggled to true, this overrides always_show
        ".DS_Store",
        --"thumbs.db",
      },
      never_show_by_pattern = { -- uses glob style patterns
        "*.o",
        --".null-ls_*",
      },
    },
    filesystem = {
      follow_current_file = {
        enabled = true,
      },
    },
  },
  keys = {
    { "<leader>ee", "<CMD>Neotree toggle<CR>" },
    { "<leader>eo", "<CMD>Neotree focus<CR>" },
    { "<leader>es", "<CMD>Neotree show<CR>" },
    { "<leader>ef", "<CMD>Neotree float<CR>" },
    { "<leader>el", "<CMD>Neotree left<CR>" },
    { "<leader>er", "<CMD>Neotree right<CR>" },
    { "<leader>e", "<CMD>Neotree toggle<CR>", desc = "Explorer NeoTree (root dir)", remap = true },
  },
}
