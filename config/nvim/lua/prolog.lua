-- Prolog support (filetype, LSP via swipl lsp_server, and fallback linter).
-- To remove: delete this file (and optionally the `pcall(require, "prolog")` line in init.lua).

-- 1. Ensure .pl / .pro / .plt are detected as Prolog instead of Perl
vim.g.filetype_pl = "prolog"
vim.filetype.add({
  extension = {
    pl = "prolog",
    pro = "prolog",
    plt = "prolog",
  },
})

-- 2. LSP (SWI-Prolog lsp_server)
-- Requires:
--   - swi-prolog installed on the system (in rasa: `sudo rasa add swi-prolog`)
--   - lsp_server pack: `swipl -g "pack_install(lsp_server, [interactive(false)])" -t halt`
if vim.fn.executable("swipl") == 1 then
  local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
  local capabilities = ok_cmp and cmp_lsp.default_capabilities() or nil

  if vim.lsp and vim.lsp.config and vim.lsp.enable then
    vim.lsp.config("prolog_ls", {
      capabilities = capabilities,
    })
    vim.lsp.enable("prolog_ls")
  else
    local ok_lsp, lspconfig = pcall(require, "lspconfig")
    if ok_lsp and rawget(lspconfig, "prolog_ls") then
      lspconfig.prolog_ls.setup({ capabilities = capabilities })
    end
  end
end

-- 3. Fallback linter using `swipl` when no LSP client is attached (e.g. if lsp_server pack isn't installed)
local lint_ns = vim.api.nvim_create_namespace("prolog_swipl_lint")

local function lint_prolog_buf(bufnr)
  if vim.fn.executable("swipl") ~= 1 then
    return
  end
  local clients = vim.lsp.get_clients({ bufnr = bufnr, name = "prolog_ls" })
  if #clients > 0 then
    vim.diagnostic.reset(lint_ns, bufnr)
    return
  end

  local file = vim.api.nvim_buf_get_name(bufnr)
  if file == "" or vim.fn.filereadable(file) ~= 1 then
    return
  end

  vim.system(
    { "swipl", "-q", "-g", "consult(user_input)", "-t", "halt" },
    { stdin = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false), text = true },
    function(res)
      vim.schedule(function()
        if not vim.api.nvim_buf_is_valid(bufnr) then
          return
        end
        local diagnostics = {}
        local output = (res.stderr or "") .. "\n" .. (res.stdout or "")
        for line in output:gmatch("[^\r\n]+") do
          local sev_str, lnum, col, msg = line:match("^(%u+):%s*[^:]+:(%d+):(%d+):%s*(.+)$")
          if not lnum then
            sev_str, lnum, msg = line:match("^(%u+):%s*[^:]+:(%d+):%s*(.+)$")
          end
          if lnum then
            local severity = vim.diagnostic.severity.WARN
            if sev_str == "ERROR" then
              severity = vim.diagnostic.severity.ERROR
            end
            table.insert(diagnostics, {
              lnum = math.max(0, tonumber(lnum) - 1),
              col = col and math.max(0, tonumber(col) - 1) or 0,
              severity = severity,
              source = "swipl",
              message = msg,
            })
          end
        end
        vim.diagnostic.set(lint_ns, bufnr, diagnostics)
      end)
    end
  )
end

local group = vim.api.nvim_create_augroup("PrologSetup", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "prolog",
  callback = function(ev)
    vim.bo[ev.buf].commentstring = "% %s"
    vim.bo[ev.buf].tabstop = 4
    vim.bo[ev.buf].shiftwidth = 4
    vim.bo[ev.buf].expandtab = true

    -- Quick keymap to run current Prolog file in a terminal split
    vim.keymap.set("n", "<leader>pr", function()
      local file = vim.api.nvim_buf_get_name(ev.buf)
      vim.cmd("split | terminal swipl " .. vim.fn.shellescape(file))
    end, { buffer = ev.buf, desc = "Run file in swipl" })

    lint_prolog_buf(ev.buf)
  end,
})

vim.api.nvim_create_autocmd({ "BufWritePost" }, {
  group = group,
  pattern = { "*.pl", "*.pro", "*.plt" },
  callback = function(ev)
    if vim.bo[ev.buf].filetype == "prolog" then
      lint_prolog_buf(ev.buf)
    end
  end,
})
