return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = false, timeout_ms = 5000, lsp_fallback = true })
        end,
        desc = "Format buffer",
      },
    },
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          ada = { "gnatformat" },
          c = { "clang_format" },
          cpp = { "clang_format" },
          cs = { "csharpier" },
          go = { "goimports", "gofmt" },
          java = { "google-java-format" },
          kotlin = { "ktlint" },
          rust = { "rustfmt" },
          python = { "ruff_format", "ruff_organize_imports" },
        },
        formatters = {
          gnatformat = {
            command = "gnatformat",
            args = {
              "--pipe",
              "--width=79",
              "--indentation=3",
              "$FILENAME",
            },
            stdin = true,
          },
        },
        -- Uncomment the next line to format on save:
        -- format_on_save = { timeout_ms = 3000, lsp_fallback = true },
      })
    end,
  },
}
