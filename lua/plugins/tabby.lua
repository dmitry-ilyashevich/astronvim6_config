return {
  {
    "TabbyML/vim-tabby",
    lazy = false,
    dependencies = {
      "neovim/nvim-lspconfig",
    },
    init = function()
      -- vim.g.tabby_agent_start_command = {"npx", "tabby-agent", "--stdio"}
      vim.g.tabby_inline_completion_trigger = "auto"

      -- ponytail: vim-tabby calls make_position_params() without position_encoding,
      -- which Neovim 0.13 rejects. Default it to utf-16 (LSP default). Drop once upstream fixes it.
      local make_position_params = vim.lsp.util.make_position_params
      vim.lsp.util.make_position_params = function(window, position_encoding)
        return make_position_params(window, position_encoding or "utf-16")
      end
    end,
  },
}
