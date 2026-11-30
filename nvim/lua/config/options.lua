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

-- WSL: portapapeles compartido con Windows.
-- Se fuerza UTF-8 en PowerShell: si no, usa el code page de la consola
-- (p. ej. CP850) y corrompe acentos y caracteres de caja (┌─┐, │, ►) al copiar/pegar.
if vim.fn.has("wsl") == 1 then
  -- Ojo: Neovim divide el comando por espacios y lo ejecuta sin shell, así que
  -- no deben usarse comillas externas (PowerShell uniría los argumentos y las
  -- interpretaría como un string literal en vez de ejecutar el script).
  local copiar = 'powershell.exe -NoProfile -Command [Console]::InputEncoding=[Text.Encoding]::UTF8; Set-Clipboard -Value ([Console]::In.ReadToEnd())'
  local pegar = 'powershell.exe -NoProfile -Command [Console]::OutputEncoding=[Text.Encoding]::UTF8; [Console]::Out.Write(((Get-Clipboard -Raw) -replace [char]13, ""))'
  vim.g.clipboard = {
    name = "WslClipboard",
    copy = { ["+"] = copiar, ["*"] = copiar },
    paste = { ["+"] = pegar, ["*"] = pegar },
    cache_enabled = 0,
  }
end
