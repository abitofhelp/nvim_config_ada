local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Ada file settings
autocmd("FileType", {
  group = augroup("AdaSettings", { clear = true }),
  pattern = "ada",
  callback = function()
    vim.bo.tabstop = 3
    vim.bo.shiftwidth = 3
    vim.bo.softtabstop = 3
    vim.bo.expandtab = true
    vim.bo.textwidth = 79
    vim.wo.colorcolumn = "79"
  end,
})

-- C/C++ file settings
autocmd("FileType", {
  group = augroup("CppSettings", { clear = true }),
  pattern = { "c", "cpp" },
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 120
    vim.wo.colorcolumn = "120"
  end,
})

-- Java file settings
autocmd("FileType", {
  group = augroup("JavaSettings", { clear = true }),
  pattern = "java",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 120
    vim.wo.colorcolumn = "120"
  end,
})

-- Kotlin file settings
autocmd("FileType", {
  group = augroup("KotlinSettings", { clear = true }),
  pattern = "kotlin",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 120
    vim.wo.colorcolumn = "120"
  end,
})

-- C# file settings
autocmd("FileType", {
  group = augroup("CsharpSettings", { clear = true }),
  pattern = "cs",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 120
    vim.wo.colorcolumn = "120"
  end,
})

-- Python file settings
autocmd("FileType", {
  group = augroup("PythonSettings", { clear = true }),
  pattern = "python",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 88
    vim.wo.colorcolumn = "88"
  end,
})

-- Rust file settings
autocmd("FileType", {
  group = augroup("RustSettings", { clear = true }),
  pattern = "rust",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = true
    vim.bo.textwidth = 100
    vim.wo.colorcolumn = "100"
  end,
})

-- Go file settings
autocmd("FileType", {
  group = augroup("GoSettings", { clear = true }),
  pattern = "go",
  callback = function()
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
    vim.bo.expandtab = false  -- Go uses tabs
    vim.bo.textwidth = 120
    vim.wo.colorcolumn = "120"
  end,
})

-- GPR files as Ada
autocmd({ "BufRead", "BufNewFile" }, {
  group = augroup("GprFileType", { clear = true }),
  pattern = "*.gpr",
  callback = function()
    vim.bo.filetype = "ada"
  end,
})

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})

-- Remove trailing whitespace on save for Ada files
autocmd("BufWritePre", {
  group = augroup("TrimWhitespace", { clear = true }),
  pattern = { "*.adb", "*.ads", "*.gpr", "*.c", "*.h", "*.cpp", "*.hpp", "*.cc", "*.cs", "*.go", "*.java", "*.kt", "*.kts", "*.py", "*.rs" },
  callback = function()
    local pos = vim.api.nvim_win_get_cursor(0)
    vim.cmd([[%s/\s\+$//e]])
    vim.api.nvim_win_set_cursor(0, pos)
  end,
})

-- Return to last edit position when opening files
autocmd("BufReadPost", {
  group = augroup("LastPosition", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local line_count = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
