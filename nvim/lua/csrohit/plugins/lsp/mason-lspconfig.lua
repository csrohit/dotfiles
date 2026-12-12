--File: lua/csrohit/plugins/lsp/mason-lspconfig.lua

return {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim' },
    opts = {
        ensure_installed = {
            "lua_ls",
        },
        automatic_installation =
        {
            exclude = { "clangd" },
        },
    },
}
