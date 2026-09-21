
--File: lua/csrohit/plugins/lsp/mason.lua

return {
    'williamboman/mason.nvim',
    opts = {
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗",
            },
        },
    },
}
