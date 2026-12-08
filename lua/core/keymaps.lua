-- Definir leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap

-- Navegação entre janelas
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Janela à esquerda" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Janela à direita" })

-- Telescope (fuzzy finder)
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Buscar arquivos" })
keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Buscar texto" })
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buffers abertos" })

-- Terminal integrado
-- <C-\> abre/fecha (definido no toggleterm), <leader>tt também abre no modo normal.
-- Antes era <leader>t, que conflitava com <leader>th e disparava ao digitar espaço+t no modo insert.
keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })
keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Sair do modo terminal" })

-- Troca de temas
keymap.set("n", "<leader>th", "<cmd>Telescope colorscheme<cr>", { desc = "Trocar tema" })

-- Tab estilo VS Code: indentar/desindentar seleção mantendo a seleção
keymap.set("v", "<Tab>", ">gv", { desc = "Indentar" })
keymap.set("v", "<S-Tab>", "<gv", { desc = "Desindentar" })
keymap.set("n", "<S-Tab>", "<<", { desc = "Desindentar linha" })
-- (no modo insert, <S-Tab> desindenta quando não há menu de sugestões; ver cmp.lua)

local M = {}

-- Keymaps do LSP: chamados no LspAttach, só no buffer com servidor ativo
M.setup_lsp_keymaps = function(buf)
  local function map(lhs, rhs, desc)
    keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
  end
  map("gd", vim.lsp.buf.definition, "Ir para definição")
  map("K", vim.lsp.buf.hover, "Documentação")
  map("<leader>rn", vim.lsp.buf.rename, "Renomear")
  map("<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("<F2>", vim.lsp.buf.rename, "Renomear (VS Code)")
  map("<F12>", vim.lsp.buf.definition, "Ir para definição (VS Code)")
end

-- Keymaps do nvim-cmp: retorna a tabela para cmp.setup({ mapping = ... }).
-- Antes eram vim.keymap.set globais no modo insert, o que quebrava <Tab>, <Up>, <Down>
-- e <C-e> mesmo sem o menu aberto.
M.cmp_mappings = function(cmp, luasnip)
  return cmp.mapping.preset.insert({
    -- Tab como no VS Code: aceita sugestão > pula no snippet > insere tab normal
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.confirm({ select = true })
      elseif luasnip.locally_jumpable(1) then
        luasnip.jump(1)
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.locally_jumpable(-1) then
        luasnip.jump(-1)
      else
        -- desindenta a linha, como Shift+Tab no VS Code
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-d>", true, false, true), "n", false)
      end
    end, { "i", "s" }),
    ["<CR>"] = cmp.mapping.confirm({ select = false }), -- Enter só aceita se você escolheu um item
    ["<Down>"] = cmp.mapping.select_next_item(),
    ["<Up>"] = cmp.mapping.select_prev_item(),
    ["<C-Space>"] = cmp.mapping.complete(), -- abrir sugestões manualmente (como no VS Code)
    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-e>"] = cmp.mapping.abort(),
  })
end

return M
