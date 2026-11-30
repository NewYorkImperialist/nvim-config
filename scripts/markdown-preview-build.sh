#!/bin/sh
# Build step for markdown-preview.nvim (run by lazy.nvim from the plugin dir).
# If `:Lazy update` ever fails for markdown-preview with "local changes would be
# overwritten", run:  git -C ~/.local/share/nvim/lazy/markdown-preview.nvim checkout -- .
# then update again; this script reapplies everything below.
set -e
cd app

# The prebuilt macOS binary won't run on this macOS ("Unknown system error -88").
# Install the node deps and delete the binary so the plugin runs its server with node.
npm install
rm -f bin/markdown-preview-*

# Use the site's favicon in the preview tab.
cp ~/dev/web/jayden-lin/favicon.png _static/favicon.ico

# Plugin bug: after loading, the page rewrites its URL from /page/N to /N, which
# the server doesn't serve, so reloading the tab gave a 404. Rewrite to /page/N.
perl -pi -e 's#replaceState\(null,"","/"\.concat\(e\)\)#replaceState(null,"","/page/".concat(e))#' \
  out/_next/static/*/pages/index.js

# And redirect /N to /page/N, so tabs left on the broken URL recover on reload.
grep -q "stale tabs" routes.js || perl -0pi -e 's#// /page/:number#// /N -> /page/N (stale tabs)\nuse((req, res, next) => {\n  const m = req.asPath.match(/^\\/(\\d+)\\/?\$/)\n  if (m) {\n    res.writeHead(302, { Location: "/page/" + m[1] })\n    return res.end()\n  }\n  next()\n})\n\n// /page/:number#' routes.js
