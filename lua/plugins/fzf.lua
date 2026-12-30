return {
  {
    "ibhagwan/fzf-lua",
    opts = function(_, opts)
      local config = require("fzf-lua").config
      config.defaults.keymap.fzf["shift-down"] = "preview-down"
      config.defaults.keymap.fzf["shift-up"] = "preview-up"
      config.defaults.keymap.fzf["shift-left"] = "preview-page-up"
      config.defaults.keymap.fzf["shift-right"] = "preview-page-down"
    end,
  },
}
