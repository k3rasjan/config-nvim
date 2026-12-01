return {
    -- Gruvbox Colorscheme
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000, -- High priority so it loads first
        config = function()
            -- require('gruvbox').setup({
            --     transparent_mode = true,
            -- })
            -- vim.cmd.colorscheme("gruvbox")
        end,
    },
    -- MonoGlow
    {
        "wnkz/monoglow.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            on_colors = function(colors)
                -- Keep the green glow accent
                colors.glow = "#1bfd9c"

                -- Replace slate-blue and teal tones with neutral grays
                colors.lack = "#737373"   -- was #708090
                colors.blue1 = "#a1a1a1"  -- was #66b2b2
                colors.blue2 = "#d4d4d4"  -- was #49c4c4
                colors.luster = "#8a8a8a" -- muted teal accent -> neutral gray
            end,
            on_highlights = function(hl, c)
                -- 1. Quiet grayscale syntax (3 levels: dim, normal, bright)
                hl.Comment = { fg = "#555555" }
                hl["@comment"] = { fg = "#555555" }

                hl.Operator = { fg = "#7a7a7a" }
                hl["@operator"] = { fg = "#7a7a7a" }
                hl.String = { fg = "#a1a1a1" }
                hl["@string"] = { fg = "#a1a1a1" }
                hl.Keyword = { fg = "#c0c0c0" }
                hl["@keyword"] = { fg = "#c0c0c0" }
                hl.Boolean = { fg = "#c0c0c0" }
                hl["@boolean"] = { fg = "#c0c0c0" }
                hl["@keyword.return"] = { fg = "#c0c0c0" }

                -- 2. Only function/class definitions pop in bright white
                hl.Function = { fg = "#ffffff" }
                hl["@function"] = { fg = "#ffffff" }
                hl["@keyword.function"] = { fg = "#ffffff" }
                hl["@keyword.type"] = { fg = "#ffffff" }

                -- 3. Green strictly for UI focus
                hl.CursorLineNr = { fg = c.glow }
                hl.Search = { bg = c.glow, fg = "#1c1c1c" }
                hl.IncSearch = { bg = "#ffffff", fg = "#1c1c1c" }

                -- 4. Diagnostics
                hl.DiagnosticError = { fg = "#fd1b7c" }
                hl.DiagnosticWarn = { fg = "#e0af68" }
                hl.DiagnosticInfo = { fg = "#7a7a7a" }
                hl.DiagnosticHint = { fg = "#555555" }
            end,
        },
        config = function(_, opts)
            require("monoglow").setup(opts)
            vim.cmd.colorscheme("monoglow-void")
        end,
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
