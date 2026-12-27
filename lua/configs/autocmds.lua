local augroup = vim.api.nvim_create_augroup("LspFormattingAndImports", { clear = true })

-- Organize imports for JS/TS
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
  callback = function(args)
    if #vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/codeAction" }) == 0 then
      return
    end
    vim.lsp.buf.code_action({
      context = { only = { "source.organizeImports" } },
      apply = true,
    })
  end,
})

-- Format on save (all files with LSP)
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function(args)
    local clients = vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" })
    if #clients == 0 then
      return
    end
    vim.lsp.buf.format({ bufnr = args.buf, async = false })
  end,
})
