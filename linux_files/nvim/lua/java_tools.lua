local mason_ok, mason = pcall(require, "mason")

if not mason_ok then
  vim.notify("mason.nvim could not be loaded", vim.log.levels.ERROR)
  return
end

mason.setup()
