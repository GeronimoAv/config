-- Mostrar archivos y carpetas ocultas (dotfiles) e ignoradas por git en Snacks.
-- Por defecto `hidden = false` e `ignored = false`; con esto aparecen al abrir
-- <leader>e / <leader>fe (incluye .github/, .env, node_modules/, etc.).
-- Para alternarlos dentro del explorador: `H` (ocultos) e `I` (ignorados).
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true,
          -- Mostrar también lo ignorado por .gitignore (.github/, .env, ...).
          -- Se puede alternar dentro del explorador con `I`.
          ignored = true,
          -- ...pero mantener oculta la carpeta interna de git (.git).
          exclude = { ".git" },
        },
        -- <leader><space> (Find Files): mostrar también dotfiles (.gitignore, .env, ...).
        -- Dentro del selector se pueden alternar: Alt-h (ocultos) y Alt-i (ignorados por git).
        files = {
          hidden = true,
          ignored = true,
          exclude = { ".git" },
        },
      },
    },
  },
}
