return {
  {
    "iamcco/markdown-preview.nvim",
    -- Builds with npm (the prebuilt binary won't run here), sets the site
    -- favicon, and patches the plugin's reload-404 bug. See the script.
    build = "sh " .. vim.fn.stdpath("config") .. "/scripts/markdown-preview-build.sh",
    -- Same keys as omni-preview uses for Typst. omni-preview can't start this
    -- plugin itself (it only finds previewers with a Lua module), so these
    -- Markdown-only mappings take over Space p o / Space p c in .md files.
    keys = {
      { "<leader>po", "<cmd>MarkdownPreview<cr>", ft = "markdown", desc = "Markdown Preview Start" },
      { "<leader>pc", "<cmd>MarkdownPreviewStop<cr>", ft = "markdown", desc = "Markdown Preview Stop" },
    },
    init = function()
      -- Browser tab title = the post's frontmatter `title:` (falls back to the
      -- file name). The plugin re-reads this variable on every refresh, so
      -- editing the title updates the tab live.
      local function frontmatter_title(buf)
        local lines = vim.api.nvim_buf_get_lines(buf, 0, 50, false)
        if lines[1] ~= "---" then
          return nil
        end
        for i = 2, #lines do
          if lines[i] == "---" then
            return nil
          end
          local t = lines[i]:match("^title:%s*(.-)%s*$")
          if t then
            t = t:gsub('^"(.*)"$', "%1"):gsub("^'(.*)'$", "%1")
            return t ~= "" and t or nil
          end
        end
      end
      vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
        pattern = "*.md",
        callback = function(ev)
          vim.g.mkdp_page_title = frontmatter_title(ev.buf) or "${name}"
        end,
      })

      -- Style the preview like jaydenlin.net blog posts.
      vim.g.mkdp_markdown_css = vim.fn.stdpath("config") .. "/markdown-preview.css"
      vim.g.mkdp_theme = "light"
      -- Fixed port so the preview URL survives restarts (default is random).
      vim.g.mkdp_port = "8870"
      vim.g.mkdp_echo_preview_url = 1
      -- Keep the preview open when switching buffers, and reuse one tab.
      vim.g.mkdp_auto_close = 0
      vim.g.mkdp_combine_preview = 1
    end,
  },
}
