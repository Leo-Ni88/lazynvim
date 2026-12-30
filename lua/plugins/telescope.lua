return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      config = function()
        require("telescope").load_extension("fzf")
      end,
    },
    opts = function()
      local actions = require("telescope.actions")
      return {
        defaults = {
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-h>"] = actions.results_scrolling_left,
              ["<C-l>"] = actions.results_scrolling_right,
              ["<M-j>"] = actions.preview_scrolling_down,
              ["<M-k>"] = actions.preview_scrolling_up,
              ["<M-h>"] = actions.preview_scrolling_left,
              ["<M-l>"] = actions.preview_scrolling_right,
            },
          },
        layout_strategy = "horizontal", -- center/horizontal ..
        layout_config = {
          height = 0.90,
          width = 0.90,
          mirror = false,
          prompt_position = "bottom",
          preview_width = 0.45,
        },
      },
      pickers = {
        find_files = {
          -- find_command = { "fd", "-I", "-s" },
          hidden = true,
          no_ignore = true,
        },
        live_grep = {
          additional_args = {
            "--max-columns=150",
            "--max-columns-preview",
            "--no-ignore",
            "--glob=!.git/*",
            "--colors=line:none",
            "--colors=line:style:bold",
            "--smart-case",
          },
          disable_coordinates = false,
        },
        grep_string = {
          additional_args = {
            "--max-columns=150",
            "--max-columns-preview",
            "--no-ignore",
            "--glob=!.git/*",
            "--colors=line:none",
            "--colors=line:style:bold",
            "--smart-case",
          },
          use_regex = true,
        },
        },
      }
    end,
    -- keys = {
    --   { "<leader>/", "<cmd>Telescope live_grep<cr>", desc = "Live grep (root dir)" },
    --   { "<leader><space>", "<cmd>Telescope find_files<cr>", desc = "Find Files (root dir)" },
    --   { "<leader>sG", Util.pick("live_grep"), desc = "Grep (root dir)" },
    --   { "<leader>sg", Util.pick("live_grep", { cwd = false }), desc = "Grep (cwd)" },
    --   { "<leader>sW", Util.pick("grep_string", { word_match = "-w" }), desc = "Word (root dir)" },
    --   { "<leader>sw", Util.telescope("grep_string", { cwd = false, word_match = "-w" }), desc = "Word (cwd)" },
    -- },
  },
  {
    "nvim-telescope/telescope-fzf-native.nvim",
    build = "make",
    opts = {
      extensions = {
        fzf = {
          fuzzy = true, -- false will only do exact matching
          override_generic_sorter = true, -- override the generic sorter
          override_file_sorter = true, -- override the file sorter
          case_mode = "smart_case", -- or "ignore_case" or "respect_case"
        },
      },
    },
  },
}
