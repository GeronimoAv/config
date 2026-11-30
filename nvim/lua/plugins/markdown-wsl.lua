return {
  {
    "iamcco/markdown-preview.nvim",
    -- El binario precompilado da segmentation fault en este WSL: usar Node.
    build = "cd app && npm install --omit=dev --no-audit --no-fund",
    init = function()
      -- WSL: abrir el navegador de Windows en vez de buscar uno dentro de Linux.
      if vim.fn.has("wsl") == 1 then
        vim.cmd([[
          function! OpenMarkdownPreview(url)
            call jobstart(['explorer.exe', a:url], {'detach': v:true})
          endfunction
        ]])
        vim.g.mkdp_browserfunc = "OpenMarkdownPreview"
      end
      vim.g.mkdp_echo_preview_url = 1
    end,
  },
}
