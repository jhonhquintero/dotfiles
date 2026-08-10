local mason_ok, mason = pcall(require, "mason")
if not mason_ok then
  vim.notify("mason.nvim could not be loaded", vim.log.levels.ERROR)
  return
end

local mason_lspconfig_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
if not mason_lspconfig_ok then
  vim.notify("mason-lspconfig.nvim could not be loaded", vim.log.levels.ERROR)
  return
end

local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if cmp_ok then
  capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

local function on_attach(_, bufnr)
  local function map(mode, lhs, rhs, description)
    vim.keymap.set(mode, lhs, rhs, {
      buffer = bufnr,
      silent = true,
      desc = description,
    })
  end

  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
  map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
  map("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")
  map("n", "gr", vim.lsp.buf.references, "Find references")
  map("n", "K", vim.lsp.buf.hover, "Show documentation")
  map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
  map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>lf", function()
    vim.lsp.buf.format({ async = true })
  end, "Format with LSP")
end

mason.setup()

-- These defaults apply to every native LSP configuration, including servers
-- enabled automatically by mason-lspconfig.
vim.lsp.config("*", {
  capabilities = capabilities,
  on_attach = on_attach,
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = { vim.env.VIMRUNTIME },
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

mason_lspconfig.setup({
  ensure_installed = {
    "elixirls",
    "ts_ls",
    "ruby_lsp",
    "pyright",
    "lua_ls",
    "intelephense",
    "bashls",
    "jsonls",
    "jdtls",
  },
  automatic_enable = {
    exclude = {
      -- Java is started manually by ftplugin/java.lua through nvim-jdtls.
      "jdtls",
    },
  },
})
