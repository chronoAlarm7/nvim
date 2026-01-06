return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            -- 1. Setup Mason
            require("mason").setup()

            -- 2. Setup Mason-LSPConfig with "handlers"
            -- This automatically handles the setup for every server you install
            require("mason-lspconfig").setup({
                ensure_installed = { "jdtls", "html", "cssls" },
                automatic_installation = true,
                
                handlers = {
                    -- The default handler: applied to every server (jdtls, html, cssls)
                    function(server_name)
                        local capabilities = require("cmp_nvim_lsp").default_capabilities()
                        require("lspconfig")[server_name].setup({
                            capabilities = capabilities,
                        })
                    end,
                },
            })
        end,
    }
}
