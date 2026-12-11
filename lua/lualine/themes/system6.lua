-- Tema do lualine para o system6: o bloco do modo é invertido (como o workspace ativo da Waybar);
-- o texto do resto fica cinza. Só o modo "replace" usa o vermelho forte; os outros, as cores ANSI dessaturadas.
local c = require("core.palette")
local line = c.mix(c.BG, c.LINE, 0.5)

local function mode(accent)
  return {
    a = { fg = c.BG, bg = accent, gui = "bold" },
    b = { fg = c.FG, bg = line },
    c = { fg = c.DIM, bg = c.BG },
  }
end

return {
  normal = mode(c.FG),
  insert = mode(c.ANSI_GREEN),
  visual = mode(c.ANSI_BLUE),
  replace = mode(c.CRIT),
  command = mode(c.ANSI_YELLOW),
  terminal = mode(c.ANSI_MAGENTA),
  inactive = {
    a = { fg = c.DIM, bg = c.BG },
    b = { fg = c.DIM, bg = c.BG },
    c = { fg = c.DIM, bg = c.BG },
  },
}
