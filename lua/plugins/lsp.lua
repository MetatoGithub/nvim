-- claude code ahh config

return {
  "neovim/nvim-lspconfig",
  lazy = false,
  config = function()
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = { library = { vim.env.VIMRUNTIME } },
        },
      },
    })

    vim.lsp.enable({ "html", "cssls", "intelephense", "ts7", "lua_ls" })

    vim.opt.completeopt = { "menuone", "noselect", "popup" }

    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client:supports_method("textDocument/completion") then
          vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        end
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf })
        vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { buffer = args.buf })
      end,
    })

    vim.diagnostic.config({ virtual_text = true })
  end,
}
