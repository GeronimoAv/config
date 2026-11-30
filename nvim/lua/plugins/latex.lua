return {
  {
    "lervag/vimtex",
    -- v2.18 es la última versión compatible con Neovim 0.11 (las siguientes
    -- exigen Neovim 0.12.4+). Quitar este pin al actualizar Neovim.
    commit = "cb1374f1f3f9717ea91787c54dc11031d673aea5",
    init = function()
      -- Compilador: latexmk + pdflatex, equivalentes a .vscode/settings.json
      -- del proyecto CV. VimTeX añade -pdf por su cuenta según el motor.
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        executable = "latexmk",
        continuous = 0, -- una compilación por guardado, sin dejar latexmk -pvc vivo
        callback = 1,
        options = {
          "-synctex=1",
          "-interaction=nonstopmode",
          "-file-line-error",
        },
      }

      -- Visor: Zathura dentro de WSL (WSLg). Con xdotool se reutiliza la
      -- ventana y se enfoca Neovim al hacer inverse search; sin xdotool se
      -- usa la variante simple.
      vim.g.vimtex_view_method = vim.fn.executable("xdotool") == 1 and "zathura" or "zathura_simple"
      vim.g.vimtex_view_zathura_use_synctex = 1
      vim.g.vimtex_view_zathura_check_libsynctex = 1

      -- El PDF se abre con <localleader>lv. No lo abrimos en cada compilación
      -- para no lanzar una instancia nueva de Zathura en cada guardado.
      vim.g.vimtex_view_automatic = 0
    end,
  },
}
