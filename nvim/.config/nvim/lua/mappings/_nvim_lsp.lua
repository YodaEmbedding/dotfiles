local _M = {}

local actions_preview = require("utils").try_require("actions-preview")
local code_action = actions_preview and actions_preview.code_actions or vim.lsp.buf.code_action

---@format disable-next
local mappings = {
  -- Navigation
  { "gD",       vim.lsp.buf.declaration,    desc = "Go to declaration" },

  -- Documentation
  { "<C-k>",    vim.lsp.buf.signature_help, "i" },
  { "K",        vim.lsp.buf.hover,          desc = "Hover symbol" },

  -- Diagnostics
  { "<space>e", vim.diagnostic.open_float,  desc = "Diagnostics hover" },

  -- Refactoring
  { "<space>a", code_action,                desc = "Code actions" },
  { "<F2>",     vim.lsp.buf.rename,         desc = "Rename symbol" },
  { "<F4>",     require("utils").format,    desc = "Format document" },

  -- Navigation fallback
  { "gd",  vim.lsp.buf.definition,       desc = "Go to definition",      cond = not _G.plugin_loaded("telescope.nvim") },
  { "gi",  vim.lsp.buf.implementation,   desc = "Go to implementation",  cond = not _G.plugin_loaded("telescope.nvim") },
  { "gr",  vim.lsp.buf.references,       desc = "Go to references",      cond = not _G.plugin_loaded("telescope.nvim") },
  { "gt",  vim.lsp.buf.type_definition,  desc = "Go to type definition", cond = not _G.plugin_loaded("telescope.nvim") },
  { "gCi", vim.lsp.buf.incoming_calls,   desc = "Incoming calls",        cond = not _G.plugin_loaded("telescope.nvim") },
  { "gCo", vim.lsp.buf.outgoing_calls,   desc = "Outgoing calls",        cond = not _G.plugin_loaded("telescope.nvim") },
  { "gS",  vim.lsp.buf.document_symbol,  desc = "Document symbols",      cond = not _G.plugin_loaded("telescope.nvim") },
  { "gW",  vim.lsp.buf.workspace_symbol, desc = "Workspace symbols",     cond = not _G.plugin_loaded("telescope.nvim") },

  -- Diagnostics fallback
  { "[d", vim.diagnostic.goto_prev, desc = "Go to previous diagnostic",  cond = not _G.plugin_loaded("delimited.nvim") },
  { "]d", vim.diagnostic.goto_next, desc = "Go to next diagnostic",      cond = not _G.plugin_loaded("delimited.nvim") },
}

mappings = vim.tbl_filter(function(m)
  if m.cond == false then return false end
  m.cond = nil
  return true
end, mappings)

function _M.on_attach(client, bufnr)
  require("utils").set_buffer_local_mappings(mappings, bufnr)
end

return _M
