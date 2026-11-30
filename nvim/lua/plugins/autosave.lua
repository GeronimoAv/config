return {
  {
    "okuuva/auto-save.nvim",
    event = "VeryLazy",
    cmd = "ASToggle",
    keys = {
      { "<leader>uX", "<cmd>ASToggle<cr>", desc = "Toggle AutoSave" },
    },
    opts = {
      enabled = true,
      -- Igual que VS Code con `files.autoSave = "afterDelay"` (1 segundo):
      -- guarda 1 s después de dejar de escribir, también al salir de insertar,
      -- al perder el foco y al cambiar de buffer.
      trigger_events = {
        immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
        defer_save = { "InsertLeave", "TextChanged", "TextChangedI" },
        cancel_deferred_save = { "InsertEnter" },
      },
      debounce_delay = 1000,
      -- El autoguardado no dispara el formateo (BufWritePre): reformatear el buffer
      -- mientras escribes mueve el cursor. El formateo sigue con :w o <leader>cf.
      noautocmd = true,
      write_all_buffers = false,
      condition = function(buf)
        local fn = vim.fn
        -- Solo buffers modificados, modificables y con nombre de archivo real.
        if fn.getbufvar(buf, "&modified") ~= 1 then
          return false
        end
        if fn.getbufvar(buf, "&modifiable") ~= 1 then
          return false
        end
        if fn.getbufvar(buf, "&buftype") ~= "" then
          return false
        end
        if fn.bufname(buf) == "" then
          return false
        end
        -- Excluir buffers especiales / de interfaz.
        local ignore = {
          "alpha",
          "dashboard",
          "neo-tree",
          "NvimTree",
          "oil",
          "oil_preview",
          "trouble",
          "lazy",
          "mason",
          "help",
          "checkhealth",
          "terminal",
          "prompt",
          "nofile",
          "quickfix",
          "qf",
        }
        if vim.tbl_contains(ignore, fn.getbufvar(buf, "&filetype")) then
          return false
        end
        return true
      end,
    },
  },
}
