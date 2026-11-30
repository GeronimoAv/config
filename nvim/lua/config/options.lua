-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Números de línea absolutos (LazyVim activa relativenumber por defecto)
vim.opt.relativenumber = false

-- Copilot: usar sugerencias inline (ghost text) en vez del menú de blink.cmp,
-- para que Tab acepte la sugerencia como en VS Code.
vim.g.ai_cmp = false

-- Java 25 para jdtls (requiere Java 21+; el java del sistema es 17)
vim.env.JAVA_HOME = "/usr/lib/jvm/java-25-openjdk-amd64"

-- OmniSharp (C#) compila para net6.0; permitir ejecutarlo sobre .NET 10
vim.env.DOTNET_ROLL_FORWARD = "LatestMajor"

-- WSL: portapapeles compartido con Windows (clip.exe para copiar, PowerShell para pegar)
if vim.fn.has("wsl") == 1 then
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = { ["+"] = "clip.exe", ["*"] = "clip.exe" },
    paste = {
      ["+"] = 'powershell.exe -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
      ["*"] = 'powershell.exe -NoProfile -c [Console]::Out.Write($(Get-Clipboard -Raw).tostring().replace("`r", ""))',
    },
    cache_enabled = 0,
  }
end
