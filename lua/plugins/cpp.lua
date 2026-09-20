-- Use the Command Line Tools' clangd (Apple clang 17) rather than Mason's or
-- Homebrew's. It reads the same SDK and libc++ headers that `c++` compiles
-- with, so the editor's diagnostics match what ./build actually produces.
-- Homebrew's clangd 23 resolves Homebrew's own libc++ instead, which can accept
-- code that Apple clang then rejects.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          cmd = {
            "/Library/Developer/CommandLineTools/usr/bin/clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
          },
        },
      },
    },
  },
}
