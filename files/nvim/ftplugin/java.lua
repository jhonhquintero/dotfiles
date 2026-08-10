local jdtls_ok, jdtls = pcall(require, "jdtls")
if not jdtls_ok then
  vim.notify("nvim-jdtls could not be loaded", vim.log.levels.ERROR)
  return
end

local root_dir = jdtls.setup.find_root({
  ".git",
  "mvnw",
  "gradlew",
  "pom.xml",
  "build.gradle",
  "build.gradle.kts",
})

if root_dir == "" then
  vim.notify("No Java project root found", vim.log.levels.WARN)
  return
end

local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls-workspaces/" .. project_name
local mason_path = vim.fn.stdpath("data") .. "/mason"

local bundles = {}

local java_debug_jar = vim.fn.glob(
  mason_path
    .. "/packages/java-debug-adapter/extension/server/"
    .. "com.microsoft.java.debug.plugin-*.jar",
  true
)

if java_debug_jar ~= "" then
  table.insert(bundles, java_debug_jar)
end

local java_test_jars = vim.fn.glob(
  mason_path .. "/packages/java-test/extension/server/*.jar",
  true,
  true
)
vim.list_extend(bundles, java_test_jars)

local capabilities = vim.lsp.protocol.make_client_capabilities()
local cmp_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if cmp_ok then
  capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

local config = {
  cmd = {
    vim.fn.exepath("jdtls"),
    "-data",
    workspace_dir,
  },

  root_dir = root_dir,
  capabilities = capabilities,

  init_options = {
    bundles = bundles,
  },

  settings = {
    java = {
      signatureHelp = { enabled = true },
      configuration = {
        updateBuildConfiguration = "interactive",
      },
      sources = {
        organizeImports = {
          starThreshold = 9999,
          staticStarThreshold = 9999,
        },
      },
    },
  },

  on_attach = function(_, bufnr)
    if #bundles > 0 then
      jdtls.setup_dap({ hotcodereplace = "auto" })
      jdtls.setup.add_commands()
    end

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
    map("n", "<leader>jo", jdtls.organize_imports, "Organize Java imports")
    map("n", "<leader>lf", function()
      vim.lsp.buf.format({ async = true })
    end, "Format Java file")

    local dap_ok, dap = pcall(require, "dap")
    if not dap_ok or #bundles == 0 then
      return
    end

    map("n", "<F5>", dap.continue, "Debug: start or continue")
    map("n", "<F10>", dap.step_over, "Debug: step over")
    map("n", "<F11>", dap.step_into, "Debug: step into")
    map("n", "<F12>", dap.step_out, "Debug: step out")
    map("n", "<leader>db", dap.toggle_breakpoint, "Toggle breakpoint")
    map("n", "<leader>dB", function()
      dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
    end, "Conditional breakpoint")
    map("n", "<leader>dr", dap.repl.open, "Open debug REPL")
    map("n", "<leader>dl", dap.run_last, "Repeat last debug session")
    map("n", "<leader>dq", dap.terminate, "Terminate debugger")
  end,
}

jdtls.start_or_attach(config)
