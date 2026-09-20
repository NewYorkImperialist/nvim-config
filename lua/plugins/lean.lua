-- Lean 4 support. The toolchain itself comes from elan (`brew install elan-init`);
-- lean.nvim starts `leanls` from $PATH on its own, so mason isn't involved.
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },

    -- `require("lean").setup` is deprecated upstream, so set the config global
    -- rather than handing lazy.nvim an `opts` table.
    init = function()
      vim.g.lean_config = {
        mappings = true,
        infoview = {
          -- "auto" drops the infoview along the bottom when the window is
          -- narrow; pin it beside the code instead.
          orientation = "vertical",
          width = 1 / 3,
        },
        -- iTerm2 isn't recognized as a Kitty-graphics terminal, so lean.nvim
        -- probes it with an APC sequence and the terminal's `ESC_Gi=99999;OK`
        -- reply gets painted into the window as `=99999;OK`. Nothing here can
        -- render those images anyway, so skip the probe entirely.
        graphics = { enabled = false },
      }
    end,

    config = function()
      -- `:q` on the code window used to leave the infoview behind as the last
      -- window, so quitting took a second `:q`. Close the infoview first when
      -- it would be all that's left.
      vim.api.nvim_create_autocmd("QuitPre", {
        group = vim.api.nvim_create_augroup("lean_quit_closes_infoview", { clear = true }),
        callback = function()
          -- Quitting the infoview itself should leave the code window alone.
          if vim.bo.filetype == "leaninfo" then
            return
          end
          local current = vim.api.nvim_get_current_win()
          for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            local floating = vim.api.nvim_win_get_config(win).relative ~= ""
            local ft = vim.bo[vim.api.nvim_win_get_buf(win)].filetype
            if win ~= current and not floating and ft ~= "leaninfo" then
              return -- a real window survives this quit, so leave things be
            end
          end
          pcall(function()
            require("lean.infoview").close_all()
          end)
        end,
      })
    end,
  },
}
