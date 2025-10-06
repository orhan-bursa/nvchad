require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "ts_ls", "tailwindcss-language-server", "prettier", "eslint_d" }
-- vim.lsp.enable(servers)
local lspconfig = require "lspconfig"
local nvlsp = require "nvchad.configs.lspconfig"

for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end
-- read :h vim.lsp.config for changing options of lsp servers
