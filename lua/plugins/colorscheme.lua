return {
    -- Gruvbox Colorscheme
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000, -- High priority so it loads first
        config = function()
            require('gruvbox').setup({
                transparent_mode = true,
            })
            -- vim.cmd.colorscheme("gruvbox")
        end,
    },
    -- MonoGlow
    {
        "wnkz/monoglow.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function()
            vim.cmd.colorscheme("monoglow")
        end
    },
    -- Transparent background
    {
        "xiyaowong/transparent.nvim",
        -- groups = function()
        --     return { "Normal", "NormalNC" }
        -- end,
        config = function()
            vim.cmd("TransparentEnable")
        end
    },
}
