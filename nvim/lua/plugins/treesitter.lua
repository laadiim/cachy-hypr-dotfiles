return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        opts = {
            ensure_installed = {
                "lua",
                "javascript",
                "typescript",
                "html",
                "css",
                "python",
                "c_sharp",
                "cpp",
            },
            highlight = { enable = true },
            indent = { enable = true },
        },
    },
}
