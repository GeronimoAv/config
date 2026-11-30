-- Autocmds personalizados
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with
-- `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local latex_group = vim.api.nvim_create_augroup("latex_workflow", { clear = true })

-- ── LaTeX ────────────────────────────────────────────────────────────────────

-- Equivale a "files.trimTrailingWhitespace": true de VS Code.
local function trim_trailing_whitespace(buf)
  if not buf or not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "tex" then
    return
  end
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  local changed = false
  for i, line in ipairs(lines) do
    local trimmed = line:gsub("%s+$", "")
    if trimmed ~= line then
      lines[i] = trimmed
      changed = true
    end
  end
  if changed then
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  end
end

vim.api.nvim_create_autocmd("BufWritePre", {
  group = latex_group,
  pattern = "*.tex",
  callback = function(args)
    trim_trailing_whitespace(args.buf)
  end,
})

vim.api.nvim_create_autocmd("User", {
  group = latex_group,
  pattern = "AutoSaveWritePre",
  callback = function(args)
    trim_trailing_whitespace((args.data or {}).saved_buffer)
  end,
})

-- Compilar tras guardar o autoguardar.
-- auto-save.nvim usa `noautocmd`, así que los autoguardados no disparan
-- BufWritePost; por eso escuchamos también su evento propio.
local compile_generation = 0
local compile_delay = 2000

local function compile_latex(buf)
  if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "tex" then
    return
  end
  vim.api.nvim_buf_call(buf, function()
    vim.cmd("silent! VimtexCompileSS")
  end)
end

local function schedule_latex_compile(buf)
  compile_generation = compile_generation + 1
  local generation = compile_generation
  vim.defer_fn(function()
    if generation ~= compile_generation then
      return
    end
    compile_latex(buf)
  end, compile_delay)
end

vim.api.nvim_create_autocmd("BufWritePost", {
  group = latex_group,
  pattern = "*.tex",
  callback = function(args)
    schedule_latex_compile(args.buf)
  end,
})

vim.api.nvim_create_autocmd("User", {
  group = latex_group,
  pattern = "AutoSaveWritePost",
  callback = function(args)
    local buf = (args.data or {}).saved_buffer
    if buf then
      schedule_latex_compile(buf)
    end
  end,
})
