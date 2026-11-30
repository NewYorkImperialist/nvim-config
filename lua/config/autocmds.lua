-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Soft-wrap Lean files so long `--` and `/- -/` prose reads comfortably. This is
-- display-only: lines wrap at the window edge (so they follow resizes), break
-- between words, and continuation rows line up after the comment leader or list
-- bullet. The buffer text is never touched.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("lean_soft_wrap", { clear = true }),
  pattern = "lean",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    -- Indent wrapped rows by the width of whatever 'formatlistpat' matches.
    vim.opt_local.breakindentopt = "list:-1"
    -- Leading whitespace, then an optional `--`, `--!`, `/-`, `/--` or `/-!`
    -- leader, then an optional `1.` / `-` / `*` / `+` / `•` bullet. Every piece is
    -- optional, so code lines still line up with their own indentation.
    vim.opt_local.formatlistpat = [[^\s*\%(\%(--\|/-\)[-!]\=\s*\)\=\%(\d\+[\]:.)}\t ]\s*\|[-*+•]\s\+\)\=]]
    -- LazyVim's formatoptions include `t` and `c`, which would insert real
    -- newlines while typing if a textwidth were ever set. Keep it at 0.
    vim.opt_local.textwidth = 0
  end,
})
