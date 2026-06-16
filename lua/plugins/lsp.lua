local capabilities = require("cmp_nvim_lsp").default_capabilities()

require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "pyright",
    "jdtls",
    "clangd",
    "bashls",
    "ts_ls",
  },
})

-- Default aplicado a todos os servidores (nvim 0.11+ API)
vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = { library = vim.api.nvim_get_runtime_file("", true) },
    },
  },
})

vim.lsp.enable({ "lua_ls", "ts_ls", "pyright", "jdtls", "clangd", "bashls" })
