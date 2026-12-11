-- Paleta do tema "system6": lê ~/dotfiles/theme/palette.env (a mesma fonte do terminal, tmux, Waybar etc.),
-- então mudar uma cor lá e rodar theme/render.sh muda o Neovim junto.
-- Se o arquivo não existir (outra máquina), usa os valores abaixo, que são os mesmos.
local M = {}

local defaults = {
  BG = "000000", FG = "e6e6e6", DIM = "8a8a8a", LINE = "4a4a4a", SHADOW = "505050", CRIT = "ff5f5f",
  ANSI_BLACK = "1a1a1a", ANSI_BRBLACK = "6a6a6a", ANSI_RED = "ff5f5f", ANSI_BRRED = "ff8787",
  ANSI_GREEN = "8fa88f", ANSI_BRGREEN = "a8c0a8", ANSI_YELLOW = "b8ae8a", ANSI_BRYELLOW = "d0c6a2",
  ANSI_BLUE = "8a9bb0", ANSI_BRBLUE = "a4b4c8", ANSI_MAGENTA = "a898b0", ANSI_BRMAGENTA = "c0b0c8",
  ANSI_CYAN = "8aa8a8", ANSI_BRCYAN = "a4c0c0", ANSI_WHITE = "c0c0c0", ANSI_BRWHITE = "e6e6e6",
}

local function read_env(path)
  local f = io.open(path)
  if not f then return {} end
  local vars = {}
  for line in f:lines() do
    local key, val = line:match("^([A-Z][A-Z0-9_]*)=(%S+)")
    if key then
      local ref = val:match("^%${([%w_]+)}")
      if ref then val = vars[ref] end -- ex.: ANSI_RED=${CRIT}
      if val and val:match("^%x%x%x%x%x%x$") then vars[key] = val end
    end
  end
  f:close()
  return vars
end

local path = os.getenv("SYSTEM6_PALETTE") or (vim.env.HOME .. "/dotfiles/theme/palette.env")
local vars = vim.tbl_extend("force", defaults, read_env(path))
for k, v in pairs(vars) do M[k] = "#" .. v end

-- mistura a com b (t = 0..1 de b): para fundos sutis (linha do cursor, diff) sem sair da paleta
function M.mix(a, b, t)
  local function ch(hex, i) return tonumber(hex:sub(i, i + 1), 16) end
  local out = "#"
  for _, i in ipairs({ 2, 4, 6 }) do
    out = out .. string.format("%02x", math.floor(ch(a, i) * (1 - t) + ch(b, i) * t + 0.5))
  end
  return out
end

return M
