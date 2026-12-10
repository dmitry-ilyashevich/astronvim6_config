-- Workaround for astrocommunity.pack.sql: it calls `require("sqls").on_attach`,
-- but sqls.nvim (Neovim >= 0.11 rewrite) no longer ships a `sqls` Lua module.
-- Its buffer commands now live in the `on_attach` of its `lsp/sqls.lua` config,
-- which astrolsp's own `sqls.on_attach` overrides, so call it from here instead.

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@param opts AstroCoreOpts
  opts = function(_, opts)
    opts.autocmds = opts.autocmds or {}
    opts.autocmds.sqls_attach = {
      {
        event = "LspAttach",
        desc = "Set up sqls.nvim buffer commands",
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if not client or client.name ~= "sqls" then return end
          local plugin = require("lazy.core.config").plugins["sqls.nvim"]
          if not plugin then return end
          require("lazy").load { plugins = { "sqls.nvim" } }
          local ok, config = pcall(dofile, plugin.dir .. "/lsp/sqls.lua")
          if ok and type(config) == "table" and config.on_attach then config.on_attach(client, args.buf) end
        end,
      },
    }
  end,
}
