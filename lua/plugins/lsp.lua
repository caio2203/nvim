local capabilities = require("cmp_nvim_lsp").default_capabilities()

require("mason").setup({
  -- "lua:mason-custom" vem primeiro: sobrescreve pacotes quebrados do registro oficial (ex.: jdtls)
  registries = {
    "lua:mason-custom",
    "github:mason-org/mason-registry",
  },
})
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

-- Keymaps do LSP só nos buffers com servidor ativo (evita conflito em buffers sem LSP)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    require("core.keymaps").setup_lsp_keymaps(ev.buf)
  end,
})
