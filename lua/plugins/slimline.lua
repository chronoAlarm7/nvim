return {
    "sschleemilch/slimline.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons", -- Icons
        "lewis6991/gitsigns.nvim",     -- Git branch/diff info
    },
    config = function()
        -- 1. Setup gitsigns first (needed for git info in the statusline)
        require("gitsigns").setup()

        -- 2. Setup slimline
        require("slimline").setup({
            style = "fg", -- Options: "fg", "bg", "coding", "minimal"
            components = {
                left = { "mode", "git", "path" },
                center = {}, 
                right = { "diagnostics", "filetype_lsp", "progress" },
            },
        })
    end,
}
