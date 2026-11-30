-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- GUI-launched nvim doesn't inherit the shell's PATH, so make sure Homebrew's
-- bin is visible (git, fzf, ripgrep, mason downloads). The Apple toolchain in
-- /usr/bin is real now that the Command Line Tools are installed, so nothing
-- needs to be shadowed. Appended, not prepended, so it doesn't override tools
-- the shell put first (e.g. fnm's node over Homebrew's).
vim.env.PATH = table.concat({
  vim.env.PATH,
  "/opt/homebrew/bin",
}, ":")
