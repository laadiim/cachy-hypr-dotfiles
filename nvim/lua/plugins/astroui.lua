---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "astrodark",

    highlights = {
      init = {
        -- soft lavender noir palette
        Normal = { fg = "#ddd6e4", bg = "#1b181d" },
        NormalNC = { fg = "#a79aae", bg = "#1b181d" },
        SignColumn = { bg = "#1b181d" },
        EndOfBuffer = { fg = "#1b181d", bg = "#1b181d" },

        Cursor = { fg = "#1b181d", bg = "#c8b3ff" },
        CursorLine = { bg = "#242027" },
        CursorLineNr = { fg = "#c8b3ff", bold = true },
        LineNr = { fg = "#6f6178" },

        Visual = { bg = "#3b3042" },
        Search = { fg = "#1b181d", bg = "#d7a1c0" },
        IncSearch = { fg = "#1b181d", bg = "#c8b3ff" },

        Pmenu = { fg = "#ddd6e4", bg = "#2f2733" },
        PmenuSel = { fg = "#1b181d", bg = "#c8b3ff", bold = true },
        PmenuSbar = { bg = "#3b3042" },
        PmenuThumb = { bg = "#9f7ccc" },

        FloatBorder = { fg = "#9f7ccc", bg = "#1b181d" },
        NormalFloat = { fg = "#ddd6e4", bg = "#201c23" },

        StatusLine = { fg = "#ddd6e4", bg = "#2f2733" },
        StatusLineNC = { fg = "#8d8096", bg = "#1b181d" },

        WinSeparator = { fg = "#3b3042", bg = "#1b181d" },
        VertSplit = { fg = "#3b3042", bg = "#1b181d" },

        TabLine = { fg = "#a79aae", bg = "#1b181d" },
        TabLineFill = { bg = "#1b181d" },
        TabLineSel = { fg = "#1b181d", bg = "#c8b3ff", bold = true },

        Directory = { fg = "#c8b3ff", bold = true },
        Title = { fg = "#c8b3ff", bold = true },
        MatchParen = { fg = "#d7a1c0", bg = "#3b3042", bold = true },

        Comment = { fg = "#8d8096", italic = true },
        String = { fg = "#d7a1c0" },
        Number = { fg = "#d7a1c0" },
        Boolean = { fg = "#d7a1c0" },
        Function = { fg = "#c8b3ff" },
        Keyword = { fg = "#b894d6", italic = true },
        Identifier = { fg = "#ddd6e4" },
        Type = { fg = "#c8b3ff" },
        Constant = { fg = "#d7a1c0" },

        DiagnosticError = { fg = "#b66a82" },
        DiagnosticWarn = { fg = "#c98fa8" },
        DiagnosticInfo = { fg = "#c8b3ff" },
        DiagnosticHint = { fg = "#9f7ccc" },

        GitSignsAdd = { fg = "#c8b3ff" },
        GitSignsChange = { fg = "#d7a1c0" },
        GitSignsDelete = { fg = "#b66a82" },
      },

      astrodark = {
        Normal = { fg = "#ddd6e4", bg = "#1b181d" },
        NormalFloat = { fg = "#ddd6e4", bg = "#201c23" },
        FloatBorder = { fg = "#9f7ccc", bg = "#201c23" },
      },
    },

    icons = {
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
