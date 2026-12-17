local colorizer_ok, colorizer = pcall(require, "colorizer")
if colorizer_ok then
  colorizer.setup()
end

-- Keep the asdf-managed Python provider when available.
local python = vim.fn.systemlist("asdf which python")[1]
if vim.v.shell_error == 0 and python and python ~= "" then
  vim.g.python3_host_prog = python
end

vim.diagnostic.config({
  virtual_lines = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
  },
})
