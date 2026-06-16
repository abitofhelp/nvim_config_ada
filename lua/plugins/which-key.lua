return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    dependencies = { "echasnovski/mini.icons" },
    opts = {
      delay = 500,
      icons = { mappings = true },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
      wk.add({
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>d", group = "diagnostics/symbols" },
        { "<leader>f", group = "find" },
        { "<leader>m", group = "make" },
        { "<leader>r", group = "rename" },
        { "<leader>w", group = "save/workspace" },
        { "gc", group = "comment" },
      })
    end,
  },
}
