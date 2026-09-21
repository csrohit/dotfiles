

--File: lua/csrohit/plugins/lsp/mason-lspconfig.lua

return {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim' },
    opts = {
        ensure_installed = {
            "clangd",
            "lua_ls",
        },
        automatic_installation = true,
    },
}
