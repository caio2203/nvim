-- system6: tema escuro no estilo Macintosh System 6, igual ao do resto do desktop (Hyprland, kitty, tmux...).
-- Preto e branco com seleção por inversão; as cores de sintaxe são as mesmas ANSI dessaturadas do terminal,
-- e o vermelho forte só aparece em erros. Cores vêm de core/palette.lua (palette.env).
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "system6"

local c = require("core.palette")
local function hl(group, opts) vim.api.nvim_set_hl(0, group, opts) end

local soft = c.mix(c.BG, c.LINE, 0.35) -- fundo sutil: linha do cursor, folds

-- Terminal embutido (:terminal, toggleterm): as mesmas 16 cores do kitty
local ansi = { "BLACK", "RED", "GREEN", "YELLOW", "BLUE", "MAGENTA", "CYAN", "WHITE" }
for i, name in ipairs(ansi) do
  vim.g["terminal_color_" .. (i - 1)] = c["ANSI_" .. name]
  vim.g["terminal_color_" .. (i + 7)] = c["ANSI_BR" .. name]
end

-- Interface
hl("Normal", { fg = c.FG, bg = c.BG })
hl("NormalNC", { fg = c.FG, bg = c.BG })
hl("NormalFloat", { fg = c.FG, bg = c.BG })
hl("FloatBorder", { fg = c.FG, bg = c.BG })
hl("FloatTitle", { fg = c.BG, bg = c.FG, bold = true })
hl("Cursor", { fg = c.BG, bg = c.FG })
hl("lCursor", { link = "Cursor" })
hl("CursorIM", { link = "Cursor" })
hl("TermCursor", { fg = c.BG, bg = c.FG })
hl("CursorLine", { bg = soft })
hl("CursorColumn", { bg = soft })
hl("ColorColumn", { bg = soft })
hl("LineNr", { fg = c.ANSI_BRBLACK })
hl("CursorLineNr", { fg = c.FG, bold = true })
hl("SignColumn", { fg = c.DIM, bg = c.BG })
hl("FoldColumn", { fg = c.DIM, bg = c.BG })
hl("Folded", { fg = c.DIM, bg = soft })
hl("EndOfBuffer", { fg = c.BG })
hl("NonText", { fg = c.LINE })
hl("Whitespace", { fg = c.LINE })
hl("SpecialKey", { fg = c.LINE })
hl("Conceal", { fg = c.DIM })
hl("WinSeparator", { fg = c.LINE })
hl("VertSplit", { link = "WinSeparator" })
hl("Directory", { fg = c.FG, bold = true })
hl("Title", { fg = c.FG, bold = true })
hl("MatchParen", { fg = c.FG, bg = c.LINE, bold = true })
hl("Visual", { fg = c.BG, bg = c.FG }) -- seleção invertida
hl("VisualNOS", { fg = c.BG, bg = c.DIM })
hl("Search", { fg = c.BG, bg = c.DIM })
hl("CurSearch", { fg = c.BG, bg = c.FG })
hl("IncSearch", { fg = c.BG, bg = c.FG })
hl("Substitute", { fg = c.BG, bg = c.ANSI_YELLOW })
hl("QuickFixLine", { bg = soft, bold = true })
hl("Question", { fg = c.ANSI_GREEN })
hl("MoreMsg", { fg = c.ANSI_GREEN })
hl("ModeMsg", { fg = c.FG, bold = true })
hl("WarningMsg", { fg = c.ANSI_YELLOW })
hl("ErrorMsg", { fg = c.CRIT })
hl("StatusLine", { fg = c.FG, bg = c.BG })
hl("StatusLineNC", { fg = c.DIM, bg = c.BG })
hl("TabLine", { fg = c.DIM, bg = c.BG })
hl("TabLineFill", { bg = c.BG })
hl("TabLineSel", { fg = c.BG, bg = c.FG, bold = true })
hl("WinBar", { fg = c.FG, bg = c.BG, bold = true })
hl("WinBarNC", { fg = c.DIM, bg = c.BG })

-- Menu de completar (nvim-cmp usa Pmenu): item selecionado invertido
hl("Pmenu", { fg = c.FG, bg = c.BG })
hl("PmenuSel", { fg = c.BG, bg = c.FG })
hl("PmenuKind", { fg = c.DIM, bg = c.BG })
hl("PmenuKindSel", { fg = c.BG, bg = c.FG })
hl("PmenuExtra", { fg = c.DIM, bg = c.BG })
hl("PmenuExtraSel", { fg = c.BG, bg = c.FG })
hl("PmenuSbar", { bg = c.LINE })
hl("PmenuThumb", { bg = c.DIM })
hl("WildMenu", { fg = c.BG, bg = c.FG })

-- Sintaxe (o mesmo critério do terminal: texto claro, cores só como tempero)
hl("Comment", { fg = c.DIM })
hl("Constant", { fg = c.ANSI_YELLOW })
hl("String", { fg = c.ANSI_GREEN })
hl("Character", { fg = c.ANSI_GREEN })
hl("Number", { fg = c.ANSI_YELLOW })
hl("Boolean", { fg = c.ANSI_YELLOW })
hl("Float", { fg = c.ANSI_YELLOW })
hl("Identifier", { fg = c.FG })
hl("Function", { fg = c.ANSI_BRWHITE, bold = true })
hl("Statement", { fg = c.ANSI_BLUE })
hl("Conditional", { fg = c.ANSI_BLUE })
hl("Repeat", { fg = c.ANSI_BLUE })
hl("Label", { fg = c.ANSI_BLUE })
hl("Operator", { fg = c.DIM })
hl("Keyword", { fg = c.ANSI_BLUE })
hl("Exception", { fg = c.ANSI_BLUE })
hl("PreProc", { fg = c.ANSI_MAGENTA })
hl("Include", { fg = c.ANSI_MAGENTA })
hl("Define", { fg = c.ANSI_MAGENTA })
hl("Macro", { fg = c.ANSI_MAGENTA })
hl("PreCondit", { fg = c.ANSI_MAGENTA })
hl("Type", { fg = c.ANSI_CYAN })
hl("StorageClass", { fg = c.ANSI_BLUE })
hl("Structure", { fg = c.ANSI_CYAN })
hl("Typedef", { fg = c.ANSI_CYAN })
hl("Special", { fg = c.ANSI_MAGENTA })
hl("SpecialChar", { fg = c.ANSI_MAGENTA })
hl("Tag", { fg = c.ANSI_CYAN })
hl("Delimiter", { fg = c.DIM })
hl("SpecialComment", { fg = c.DIM, bold = true })
hl("Debug", { fg = c.ANSI_MAGENTA })
hl("Underlined", { fg = c.FG, underline = true })
hl("Ignore", { fg = c.LINE })
hl("Error", { fg = c.CRIT })
hl("Todo", { fg = c.BG, bg = c.ANSI_YELLOW, bold = true })
hl("@variable", { fg = c.FG })
hl("@variable.builtin", { fg = c.ANSI_MAGENTA })
hl("@variable.parameter", { fg = c.FG })
hl("@property", { fg = c.FG })
hl("@constructor", { fg = c.ANSI_CYAN })
hl("@punctuation", { fg = c.DIM })
hl("@tag.attribute", { fg = c.ANSI_YELLOW })
hl("@markup.heading", { fg = c.FG, bold = true })
hl("@markup.link", { fg = c.ANSI_CYAN, underline = true })
hl("@markup.raw", { fg = c.ANSI_GREEN })
hl("@markup.strong", { bold = true })

-- Diagnósticos (LSP) e diff: vermelho forte só para erro
for kind, color in pairs({ Error = c.CRIT, Warn = c.ANSI_YELLOW, Info = c.ANSI_BLUE, Hint = c.ANSI_CYAN, Ok = c.ANSI_GREEN }) do
  hl("Diagnostic" .. kind, { fg = color })
  hl("DiagnosticVirtualText" .. kind, { fg = color })
  hl("DiagnosticFloating" .. kind, { fg = color })
  hl("DiagnosticSign" .. kind, { fg = color })
  hl("DiagnosticUnderline" .. kind, { sp = color, underline = true })
end
hl("DiagnosticUnnecessary", { fg = c.DIM })
hl("LspReferenceText", { bg = c.LINE })
hl("LspReferenceRead", { bg = c.LINE })
hl("LspReferenceWrite", { bg = c.LINE, bold = true })
hl("LspInlayHint", { fg = c.ANSI_BRBLACK })
hl("DiffAdd", { bg = c.mix(c.BG, c.ANSI_GREEN, 0.25) })
hl("DiffDelete", { fg = c.CRIT, bg = c.mix(c.BG, c.CRIT, 0.25) })
hl("DiffChange", { bg = c.mix(c.BG, c.ANSI_BLUE, 0.2) })
hl("DiffText", { bg = c.mix(c.BG, c.ANSI_BLUE, 0.45) })
hl("Added", { fg = c.ANSI_GREEN })
hl("Removed", { fg = c.CRIT })
hl("Changed", { fg = c.ANSI_BLUE })
hl("SpellBad", { sp = c.CRIT, underline = true })
hl("SpellCap", { sp = c.ANSI_YELLOW, underline = true })
hl("SpellRare", { sp = c.ANSI_MAGENTA, underline = true })
hl("SpellLocal", { sp = c.ANSI_CYAN, underline = true })

-- Telescope
hl("TelescopeNormal", { fg = c.FG, bg = c.BG })
hl("TelescopeBorder", { fg = c.FG, bg = c.BG })
hl("TelescopeTitle", { fg = c.BG, bg = c.FG, bold = true })
hl("TelescopePromptNormal", { fg = c.FG, bg = c.BG })
hl("TelescopePromptBorder", { fg = c.FG, bg = c.BG })
hl("TelescopePromptPrefix", { fg = c.FG })
hl("TelescopeSelection", { fg = c.BG, bg = c.FG })
hl("TelescopeSelectionCaret", { fg = c.BG, bg = c.FG })
hl("TelescopeMultiSelection", { fg = c.ANSI_YELLOW })
hl("TelescopeMatching", { fg = c.ANSI_YELLOW, bold = true })
hl("TelescopeResultsComment", { fg = c.DIM })

-- nvim-cmp
hl("CmpItemAbbr", { fg = c.FG })
hl("CmpItemAbbrDeprecated", { fg = c.DIM, strikethrough = true })
hl("CmpItemAbbrMatch", { fg = c.ANSI_YELLOW, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.ANSI_YELLOW, bold = true })
hl("CmpItemMenu", { fg = c.DIM })
hl("CmpItemKind", { fg = c.DIM })
for kind, color in pairs({ Function = c.FG, Method = c.FG, Variable = c.FG, Field = c.FG, Keyword = c.ANSI_BLUE,
  Snippet = c.ANSI_MAGENTA, Text = c.DIM, Class = c.ANSI_CYAN, Interface = c.ANSI_CYAN, Module = c.ANSI_MAGENTA,
  Constant = c.ANSI_YELLOW, Property = c.FG }) do
  hl("CmpItemKind" .. kind, { fg = color })
end

-- Mason, lazy e toggleterm herdam Normal/FloatBorder/Title; só ajustes de destaque
hl("MasonHeader", { fg = c.BG, bg = c.FG, bold = true })
hl("MasonHighlight", { fg = c.ANSI_GREEN })
hl("MasonHighlightBlock", { fg = c.BG, bg = c.ANSI_GREEN })
hl("MasonMuted", { fg = c.DIM })
hl("LazyH1", { fg = c.BG, bg = c.FG, bold = true })
hl("LazyButton", { fg = c.FG, bg = soft })
hl("LazyButtonActive", { fg = c.BG, bg = c.FG })
