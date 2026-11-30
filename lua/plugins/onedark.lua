-- Colorscheme + syntax highlighting: navarasu/onedark.nvim "deep", with
-- treesitter AST highlighting and LSP semantic tokens both feeding a palette
-- where every syntactic category gets its own hue.
--
-- Priority order Neovim applies, lowest to highest:
--   syntax (0) < treesitter @captures (100) < LSP @lsp.type.* (125)
-- So every color below is set on BOTH the treesitter and the semantic-token
-- group. Setting only the treesitter one is why variables and parameters look
-- flat in LSP-backed buffers -- the semantic token silently wins.
return {
  {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,

    init = function()
      vim.opt.termguicolors = true
    end,

    opts = {
      style = "deep",
      transparent = false,
      term_colors = true,
      ending_tildes = false,

      code_style = {
        comments = "italic",
        keywords = "bold",
        functions = "none",
        strings = "none",
        variables = "none",
      },

      -- Virtual text stays plain colored text, no block behind it.
      diagnostics = {
        darker = false,
        undercurl = true,
        background = false,
      },

      colors = {
        -- Pure black editor background. Sidebars/floats (bg_d) sit just above
        -- it so their edges stay visible; bg1-3 (cursorline, selection, popups)
        -- keep their deep-blue tints.
        bg0 = "#000000",
        bg_d = "#0b0e14",

        -- "deep" comments default to #455574, barely above the #1a212e bg.
        grey = "#6c7d9c",

        -- One hue per category, spaced around the wheel so adjacent tokens
        -- never read as the same color at a glance.
        c_keyword = "#e06cff", -- magenta
        c_func = "#5cb8ff", -- blue
        c_method = "#36d9f0", -- cyan
        c_param = "#ff9e5e", -- orange
        c_variable = "#9db8ff", -- periwinkle (NOT plain fg)
        c_property = "#5ee8c0", -- mint  (distinct from string green)
        c_type = "#f5cf6f", -- yellow
        c_string = "#a3e072", -- green
        c_constant = "#ff7b72", -- coral
      },

      highlights = {
        -- ── Keywords: bright magenta, bold ──────────────────────────────
        ["@keyword"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.function"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.return"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.conditional"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.repeat"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.operator"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.import"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.exception"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.modifier"] = { fg = "$c_keyword", fmt = "bold" },
        ["@keyword.type"] = { fg = "$c_keyword", fmt = "bold" },
        ["@lsp.type.keyword"] = { fg = "$c_keyword", fmt = "bold" },
        ["@lsp.type.modifier"] = { fg = "$c_keyword", fmt = "bold" },
        Keyword = { fg = "$c_keyword", fmt = "bold" },
        Conditional = { fg = "$c_keyword", fmt = "bold" },
        Repeat = { fg = "$c_keyword", fmt = "bold" },
        Statement = { fg = "$c_keyword", fmt = "bold" },

        -- ── Functions and methods: bright blue / bright cyan ──────────────
        ["@function"] = { fg = "$c_func" },
        ["@function.call"] = { fg = "$c_func" },
        ["@function.builtin"] = { fg = "$c_func", fmt = "italic" },
        ["@function.macro"] = { fg = "$c_func" },
        ["@function.method"] = { fg = "$c_method" },
        ["@function.method.call"] = { fg = "$c_method" },
        ["@constructor"] = { fg = "$c_type", fmt = "bold" },
        ["@lsp.type.function"] = { fg = "$c_func" },
        ["@lsp.type.method"] = { fg = "$c_method" },
        ["@method"] = { fg = "$c_method" }, -- legacy capture name
        Function = { fg = "$c_func" },

        -- ── Parameters: bright orange ─────────────────────────────────────
        ["@variable.parameter"] = { fg = "$c_param" },
        ["@variable.parameter.builtin"] = { fg = "$c_param", fmt = "italic" },
        ["@lsp.type.parameter"] = { fg = "$c_param" },
        ["@parameter"] = { fg = "$c_param" }, -- legacy capture name
        ["@attribute"] = { fg = "$c_param" },

        -- ── Variables / fields / properties: distinct, never plain fg ─────
        ["@variable"] = { fg = "$c_variable" },
        ["@variable.builtin"] = { fg = "$c_constant", fmt = "italic" },
        ["@lsp.type.variable"] = { fg = "$c_variable" },
        ["@variable.member"] = { fg = "$c_property" },
        ["@property"] = { fg = "$c_property" },
        ["@field"] = { fg = "$c_property" }, -- legacy capture name
        ["@lsp.type.property"] = { fg = "$c_property" },
        Identifier = { fg = "$c_variable" },

        -- ── Types ─────────────────────────────────────────────────────────
        ["@type"] = { fg = "$c_type" },
        ["@type.builtin"] = { fg = "$c_type", fmt = "bold" },
        ["@type.definition"] = { fg = "$c_type" },
        ["@module"] = { fg = "$c_type", fmt = "italic" },
        ["@lsp.type.type"] = { fg = "$c_type" },
        ["@lsp.type.class"] = { fg = "$c_type" },
        ["@lsp.type.struct"] = { fg = "$c_type" },
        ["@lsp.type.interface"] = { fg = "$c_type" },
        ["@lsp.type.enum"] = { fg = "$c_type" },
        ["@lsp.type.typeParameter"] = { fg = "$c_type", fmt = "italic" },
        ["@lsp.type.namespace"] = { fg = "$c_type", fmt = "italic" },
        Type = { fg = "$c_type" },

        -- ── Strings, constants, numbers ───────────────────────────────────
        ["@string"] = { fg = "$c_string" },
        ["@string.documentation"] = { fg = "$c_string" },
        ["@string.escape"] = { fg = "$orange", fmt = "bold" },
        ["@constant"] = { fg = "$c_constant" },
        ["@constant.builtin"] = { fg = "$c_constant", fmt = "bold" },
        ["@lsp.type.enumMember"] = { fg = "$c_constant" },
        ["@number"] = { fg = "$orange" },
        ["@boolean"] = { fg = "$orange", fmt = "bold" },

        -- ── Comments and diagnostics ──────────────────────────────────────
        ["@comment"] = { fg = "$grey", fmt = "italic" },
        Comment = { fg = "$grey", fmt = "italic" },
        DiagnosticUnnecessary = { fg = "$grey", fmt = "undercurl", sp = "$grey" },
        DiagnosticVirtualTextError = { fg = "$red", bg = "NONE", fmt = "italic" },
        DiagnosticVirtualTextWarn = { fg = "$yellow", bg = "NONE", fmt = "italic" },
        DiagnosticVirtualTextInfo = { fg = "$cyan", bg = "NONE", fmt = "italic" },
        DiagnosticVirtualTextHint = { fg = "$purple", bg = "NONE", fmt = "italic" },
        DiagnosticVirtualTextOk = { fg = "$green", bg = "NONE", fmt = "italic" },

        -- Inlay hints: present but recessive, so they don't compete with code.
        LspInlayHint = { fg = "$grey", bg = "NONE", fmt = "italic" },

        -- ── Lean 4 readability (carried over; delete if unwanted) ─────────
        leanInfoGoals = { fg = "$c_func", fmt = "bold" },
        leanInfoHypName = { fg = "$c_type" },
        leanInfoExpectedType = { fg = "$c_param", fmt = "bold" },
        leanInfoInaccessibleHypName = { fg = "$grey" },
        leanSort = { fg = "$c_type", fmt = "bold" },
        leanComment = { fg = "$grey", fmt = "italic" },
        leanInfoComment = { fg = "$grey", fmt = "italic" },
        leanHoverCode = { fg = "$fg" },
      },
    },

    config = function(_, opts)
      require("onedark").setup(opts)
      require("onedark").load()
    end,
  },

  -- ── Treesitter: highlighting on, parsers installed on demand ───────────
  {
    "nvim-treesitter/nvim-treesitter",
    -- Merged into LazyVim's treesitter opts rather than replacing them, so its
    -- `ensure_installed` list and FileType autocmd stay intact.
    opts = {
      highlight = { enable = true },
      indent = { enable = true },
    },

    -- The `main` branch dropped `auto_install`, so add it back. Registered from
    -- `init` against the plugin's load event, so LazyVim's own `config` still
    -- runs untouched.
    init = function()
      local function setup_auto_install()
        local ok, TS = pcall(require, "nvim-treesitter")
        if not ok or not TS.get_installed then
          return
        end

        local installing = {} ---@type table<string, true>

        local function ensure(buf, ft)
          local lang = vim.treesitter.language.get_lang(ft)
          if not lang or installing[lang] then
            return
          end
          if vim.tbl_contains(TS.get_installed("parsers"), lang) then
            return -- already present; LazyVim's autocmd starts it
          end
          if not vim.tbl_contains(TS.get_available(), lang) then
            return -- no upstream grammar (e.g. lean) -- leave native syntax alone
          end

          installing[lang] = true
          TS.install({ lang }):await(function()
            installing[lang] = nil
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(buf) then
                pcall(vim.treesitter.start, buf)
              end
            end)
          end)
        end

        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("ts_auto_install", { clear = true }),
          callback = function(ev)
            ensure(ev.buf, ev.match)
          end,
        })

        -- Cover buffers that were already open before this hook was installed.
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.api.nvim_buf_is_loaded(buf) then
            local ft = vim.bo[buf].filetype
            if ft ~= "" then
              ensure(buf, ft)
            end
          end
        end
      end

      if package.loaded["nvim-treesitter"] then
        setup_auto_install()
      else
        vim.api.nvim_create_autocmd("User", {
          pattern = "LazyLoad",
          callback = function(ev)
            if ev.data == "nvim-treesitter" then
              setup_auto_install()
              return true -- one-shot: delete this autocmd
            end
          end,
        })
      end
    end,
  },

  -- ── LSP: semantic tokens and inlay hints ───────────────────────────────
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = true, exclude = { "vue" } },
    },
  },
}
