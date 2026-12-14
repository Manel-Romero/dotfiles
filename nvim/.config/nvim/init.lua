vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.termguicolors = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.scrolloff = 6
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.splitright = true
vim.opt.splitbelow = true

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({"git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath})
end
vim.opt.rtp:prepend(lazypath)

local function load_custom_theme()
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
  vim.g.colors_name = "plum_neon"

  local bg      = "#1e1726"
  local bg_alt  = "#281f33"
  local bg_sel  = "#3a2d4a"
  local border  = "#53416b"
  local muted   = "#8d79a8"
  local fg      = "#f3ecf8"
  local fg_dim  = "#cbbde0"

  local pink    = "#ff7eb6"
  local rose    = "#f4a3c8"
  local purple  = "#c792ff"
  local violet  = "#a875ff"
  local green   = "#6ee79a"
  local sage    = "#9ae6b4"
  local lime    = "#b8f27c"
  local magenta = "#e667b5"

  local hl = function(g, o) vim.api.nvim_set_hl(0, g, o) end

  -- UI base
  hl("Normal",       { bg = bg, fg = fg })
  hl("NormalNC",     { bg = bg, fg = fg_dim })
  hl("NormalFloat",  { bg = bg_alt, fg = fg })
  hl("FloatBorder",  { bg = bg_alt, fg = purple })
  hl("CursorLine",   { bg = bg_alt })
  hl("CursorColumn", { bg = bg_alt })
  hl("ColorColumn",  { bg = bg_alt })
  hl("LineNr",       { fg = muted })
  hl("CursorLineNr", { fg = pink, bold = true })
  hl("SignColumn",   { bg = bg, fg = muted })
  hl("Visual",       { bg = bg_sel })
  hl("Search",       { bg = bg_sel, fg = lime, bold = true })
  hl("IncSearch",    { bg = lime, fg = bg, bold = true })
  hl("CurSearch",    { bg = pink, fg = bg, bold = true })
  hl("MatchParen",   { bg = bg_sel, fg = green, bold = true })
  hl("StatusLine",   { bg = bg_alt, fg = fg })
  hl("StatusLineNC", { bg = bg, fg = muted })
  hl("WinSeparator", { fg = border })
  hl("Pmenu",        { bg = bg_alt, fg = fg })
  hl("PmenuSel",     { bg = bg_sel, fg = green, bold = true })
  hl("PmenuSbar",    { bg = bg_alt })
  hl("PmenuThumb",   { bg = border })
  hl("Directory",    { fg = purple, bold = true })
  hl("Title",        { fg = pink, bold = true })
  hl("NonText",      { fg = border })
  hl("EndOfBuffer",  { fg = bg })

  -- Classic syntax
  hl("Comment",      { fg = muted, italic = true })
  hl("Constant",     { fg = magenta })
  hl("String",       { fg = green })
  hl("Character",    { fg = green })
  hl("Number",       { fg = magenta })
  hl("Boolean",      { fg = magenta, bold = true })
  hl("Float",        { fg = magenta })
  hl("Identifier",   { fg = fg })
  hl("Function",     { fg = purple, bold = true })
  hl("Statement",    { fg = pink })
  hl("Conditional",  { fg = pink, italic = true })
  hl("Repeat",       { fg = pink, italic = true })
  hl("Label",        { fg = rose })
  hl("Operator",     { fg = sage })
  hl("Keyword",      { fg = pink, bold = true })
  hl("Exception",    { fg = pink, bold = true })
  hl("PreProc",      { fg = violet })
  hl("Include",      { fg = violet })
  hl("Define",       { fg = violet })
  hl("Macro",        { fg = violet })
  hl("Type",         { fg = lime })
  hl("StorageClass", { fg = lime })
  hl("Structure",    { fg = lime })
  hl("Typedef",      { fg = lime })
  hl("Special",      { fg = rose })
  hl("Delimiter",    { fg = fg_dim })
  hl("Error",        { fg = pink, bold = true })
  hl("Todo",         { bg = lime, fg = bg, bold = true })

  -- Treesitter
  hl("@comment",               { link = "Comment" })
  hl("@keyword",               { fg = pink, bold = true })
  hl("@keyword.function",      { fg = violet, bold = true })
  hl("@keyword.return",        { fg = pink, italic = true })
  hl("@function",              { fg = purple, bold = true })
  hl("@function.builtin",      { fg = violet })
  hl("@function.method",       { fg = purple })
  hl("@variable",              { fg = fg })
  hl("@variable.builtin",      { fg = rose, italic = true })
  hl("@variable.parameter",    { fg = rose })
  hl("@variable.member",       { fg = sage })
  hl("@property",              { fg = sage })
  hl("@field",                 { fg = sage })
  hl("@string",                { fg = green })
  hl("@string.escape",         { fg = lime })
  hl("@string.regex",          { fg = sage })
  hl("@number",                { fg = magenta })
  hl("@boolean",               { fg = magenta, bold = true })
  hl("@type",                  { fg = lime })
  hl("@type.builtin",          { fg = lime, italic = true })
  hl("@constant",              { fg = magenta })
  hl("@constant.builtin",      { fg = magenta, bold = true })
  hl("@operator",              { fg = sage })
  hl("@punctuation.bracket",   { fg = fg_dim })
  hl("@punctuation.delimiter", { fg = fg_dim })
  hl("@tag",                   { fg = pink })
  hl("@tag.attribute",         { fg = lime })
  hl("@tag.delimiter",         { fg = muted })

  -- Diagnostics & Git
  hl("DiagnosticError", { fg = pink })
  hl("DiagnosticWarn",  { fg = lime })
  hl("DiagnosticInfo",  { fg = purple })
  hl("DiagnosticHint",  { fg = green })
  hl("GitSignsAdd",     { fg = green })
  hl("GitSignsChange",  { fg = purple })
  hl("GitSignsDelete",  { fg = pink })
end

require("lazy").setup({
  {
      "nvim-neo-tree/neo-tree.nvim",
      branch = "v3.x",
      cmd = "Neotree",
      keys = {
          { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
      },
      dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
  },
  {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      event = { "BufReadPost", "BufNewFile" },
      config = function()
          vim.api.nvim_create_autocmd("FileType", {
              callback = function(ev)
                  pcall(vim.treesitter.start, ev.buf)
              end,
          })
      end,
  },
  {
      "neovim/nvim-lspconfig",
      event = { "BufReadPre", "BufNewFile" },
      dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim", "hrsh7th/cmp-nvim-lsp" },
      config = function()
          require("mason").setup()
          require("mason-lspconfig").setup({ ensure_installed = { "pyright", "clangd", "ts_ls", "cssls", "html", "sqlls" } })
          local capabilities = require("cmp_nvim_lsp").default_capabilities()
          vim.lsp.log.set_level("off")
          for _, lsp in ipairs({ "pyright", "jdtls", "clangd", "ts_ls", "cssls", "html", "sqlls" }) do
              vim.lsp.config(lsp, { capabilities = capabilities })
              vim.lsp.enable(lsp)
          end
      end,
  },
  {
      "hrsh7th/nvim-cmp",
      event = "InsertEnter",
      dependencies = { "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-buffer", "hrsh7th/cmp-path", "L3MON4D3/LuaSnip", "saadparwaiz1/cmp_luasnip" },
      config = function()
          local cmp = require("cmp")
          cmp.setup({
              snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
              mapping = cmp.mapping.preset.insert({ ['<C-Space>'] = cmp.mapping.complete(), ['<Tab>'] = cmp.mapping.confirm({ select = true }) }),
              sources = cmp.config.sources({ { name = 'nvim_lsp' }, { name = 'luasnip' } }, { { name = 'buffer' }, { name = 'path' } })
          })
      end,
  },
  {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      opts = {},
  },
  {
      "kylechui/nvim-surround",
      event = "VeryLazy",
      opts = {},
  },
  {
      "bullets-vim/bullets.vim",
      ft = { "markdown", "text" },
  },
  {
      "nvim-telescope/telescope.nvim",
      dependencies = { "nvim-lua/plenary.nvim" },
      keys = {
          { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
          { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      },
  },
  {
      "lewis6991/gitsigns.nvim",
      event = "VeryLazy",
      config = function()
          require("gitsigns").setup()
      end
  },
  {
      "NeogitOrg/neogit",
      dependencies = {
          "nvim-lua/plenary.nvim",
          "sindrets/diffview.nvim",
          "nvim-telescope/telescope.nvim",
      },
      cmd = "Neogit",
      keys = {
          { "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit" },
      },
      opts = {},
  },
  {
      "iamcco/markdown-preview.nvim",
      cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
      ft = { "markdown" },
      build = "cd app && npm install",
      init = function()
          vim.g.mkdp_filetypes = { "markdown" }
      end,
      keys = {
          { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Markdown Preview" },
      },
  },
})

load_custom_theme()
pcall(require, "prolog")

-- Window navigation with Ctrl + h/j/k/l
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, opts)
    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, opts)
  end,
})

-- Markdown editing comfort
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

-- Open binary/external files with xdg-open instead of loading raw binary into a buffer
vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = {
    "*.pdf", "*.epub",
    "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.svg", "*.bmp", "*.tiff", "*.avif", "*.heif",
    "*.mp4", "*.mkv", "*.webm", "*.avi", "*.mov", "*.flv", "*.wmv", "*.m4v",
    "*.doc", "*.docx", "*.odt", "*.rtf",
    "*.xls", "*.xlsx", "*.ods",
    "*.ppt", "*.pptx", "*.odp",
    "*.odg", "*.odf", "*.odb",
  },
  callback = function(ev)
    local file = vim.api.nvim_buf_get_name(ev.buf)
    vim.fn.jobstart({ "xdg-open", file }, { detach = true })
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(ev.buf) then
        vim.api.nvim_buf_delete(ev.buf, { force = true })
      end
    end)
  end,
})
