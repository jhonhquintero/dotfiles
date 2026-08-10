local ok, treesitter = pcall(require, "nvim-treesitter")
if not ok then
  return
end

treesitter.install({
  "javascript",
  "typescript",
  "rust",
  "elixir",
  "erlang",
  "c",
  "lua",
  "tsx",
  "scss",
  "ruby",
  "python",
  "vim",
  "bash",
  "java",
})
