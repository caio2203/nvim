require("toggleterm").setup({
  size = 15,
  open_mapping = [[<C-\>]], -- Ctrl+\ abre/fecha (funciona também no modo insert e no terminal)
  hide_numbers = true,
  shade_terminals = true,
  direction = "horizontal",
  close_on_exit = true,
})
