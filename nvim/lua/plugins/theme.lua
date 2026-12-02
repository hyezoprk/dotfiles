-- Ghostty `theme` 과 짝을 맞춘다: "light" ↔ Ayu Light, "dark" ↔ Ayu
local mode = "dark"

return {
  {
    "Shatur/neovim-ayu",
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = mode
      -- 배경은 Ghostty가 그리게 둔다 (투명)
      local none = { bg = "NONE" }
      require("ayu").setup({
        mirage = false,
        terminal = true,
        overrides = {
          Normal = none,
          NormalNC = none,
          SignColumn = none,
          -- 기본 LineNr(guide_normal)는 배경과 거의 같아 안 보여서 gutter 계열 색으로 올린다
          LineNr = { fg = mode == "light" and "#A0A6AC" or "#454B55", bg = "NONE" },
          EndOfBuffer = none,
          FoldColumn = none,
          StatusLine = none,
          StatusLineNC = none,
          TabLineFill = none,
          NormalFloat = none,
          FloatBorder = none,
          FloatTitle = none,
        },
      })
      vim.cmd.colorscheme("ayu-" .. mode)
    end
  },

  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "VeryLazy",
    config = function()
      vim.g.rainbow_delimiters = {
        highlight = {
          'RainbowDelimiterYellow',
          'RainbowDelimiterViolet',
          'RainbowDelimiterBlue',
          'RainbowDelimiterOrange',
          'RainbowDelimiterGreen',
          'RainbowDelimiterCyan',
        },
      }
    end,
  }
}
