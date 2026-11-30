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
          -- Used only for files with no compile_commands.json or
          -- compile_flags.txt. Without it clangd assumes an older standard
          -- and flags C++20 code (ranges, concepts, std::format) as errors.
          -- Projects that declare their own flags are unaffected.
          init_options = {
            fallbackFlags = { "-std=c++20", "-Wall", "-Wextra" },
          },
        },
      },
    },
  },
}
