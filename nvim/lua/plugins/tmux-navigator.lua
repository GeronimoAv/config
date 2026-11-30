return {
  {
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    keys = {
      { "<c-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Ventana izquierda (tmux)" },
      { "<c-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Ventana abajo (tmux)" },
      { "<c-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Ventana arriba (tmux)" },
      { "<c-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Ventana derecha (tmux)" },
    },
  },
}
