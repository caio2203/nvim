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

-- TypeScript 7+ (nativo) não traz tsserver.js: nesses projetos usa o LSP do próprio tsc (config tsgo) no lugar do ts_ls
local function ts_native(root)
  local ts = vim.fs.joinpath(root, "node_modules/typescript")
  return vim.uv.fs_stat(ts .. "/bin/tsc") ~= nil and vim.uv.fs_stat(ts .. "/lib/tsserver.js") == nil
end

local function root_if(name, want_native)
  local default = vim.lsp.config[name].root_dir
  return function(bufnr, on_dir)
    default(bufnr, function(root)
      if ts_native(root) == want_native then on_dir(root) end
    end)
  end
end

vim.lsp.config("ts_ls", { root_dir = root_if("ts_ls", false) })
vim.lsp.config("tsgo", {
  root_dir = root_if("tsgo", true),
  cmd = function(dispatchers, config)
    return vim.lsp.rpc.start({ vim.fs.joinpath(config.root_dir, "node_modules/.bin/tsc"), "--lsp", "--stdio" }, dispatchers)
  end,
})

vim.lsp.enable({ "lua_ls", "ts_ls", "tsgo", "pyright", "jdtls", "clangd", "bashls" })

-- Keymaps do LSP só nos buffers com servidor ativo (evita conflito em buffers sem LSP)
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    require("core.keymaps").setup_lsp_keymaps(ev.buf)
  end,
})
