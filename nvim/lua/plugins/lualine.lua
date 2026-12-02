local colors = {
  black = "#0f1419",
  -- 투명 배경 위 글자색: 밝은 테마에선 어둡게, 어두운 테마에선 밝게
  smokeWhite = vim.o.background == "light" and "#2c363c" or "#e6e1cf",
  neutral = "NONE",
  gray = "#3e4b59",
  lavender = "#beb0e2",
  salary = "#A6E3A1",
  skyblue = "#6db0e1",
  scarlet = "#cb7072",
  pink = "#ddc1bf",
  coral = "#d49ca3",
  cream = "#dfcfa6",
  orange = "fab387",
}
local hyezoprk = {
  normal = {
    a = { fg = colors.black, bg = colors.skyblue, gui = "bold" },
    b = { fg = colors.black, bg = colors.cream },
    c = { fg = colors.gray, bg = colors.neutral },
    y = { fg = colors.black, bg = colors.coral },
    z = { fg = colors.black, bg = colors.pink },
  },
  insert = {
    a = { fg = colors.black, bg = colors.salary, gui = "bold" },
    b = { fg = colors.smokeWhite, bg = colors.neutral },
    y = { fg = colors.smokeWhite, bg = colors.neutral },
  },
  visual = {
    a = { fg = colors.black, bg = colors.lavender, gui = "bold" },
    b = { fg = colors.smokeWhite, bg = colors.neutral },
  },
  replace = {
    a = { fg = colors.black, bg = colors.scarlet, gui = "bold" },
    b = { fg = colors.smokeWhite, bg = colors.neutral },
  },
  inactive = {
    a = { fg = colors.smokeWhite, bg = colors.neutral, gui = "bold" },
    b = { fg = colors.smokeWhite, bg = colors.neutral },
    c = { fg = colors.smokeWhite, bg = colors.neutral },
  },
}

local function foldername()
  local path = vim.fn.expand("%:p:~")
  local sep = package.config:sub(1, 1)
  local segments = vim.split(path, sep)
  if #segments == 0 then
    return path
  elseif #segments == 1 then
    return segments[#segments]
  else
    return segments[#segments - 1]
  end
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    require("lualine").setup({
      options = {
        theme = hyezoprk,
        component_separators = "",
        section_separators = { left = " ", right = " " },
      },
      disabled_filetypes = { "packer", "NvimTree" },
      sections = {
        lualine_a = {
          {
            "mode",
            separator = { left = "", right = "" },
            icon = "",
            fmt = function(str)
              local mode = vim.fn.mode()
              if mode == 't' then
                return "TERMINAL"
              end
              return str
            end
          },
        },
        lualine_b = {
          {
            "branch",
            icon = "",
          },
          {
            "location",
            separator = { right = "" },
          },
        },
        lualine_c = {
          "%=",
          {
            "diff",
            symbols = { added = " ", modified = " ", removed = " " },
            colored = true,
            diff_color = {
              added = { fg = colors.skyblue },
              modified = { fg = colors.cream },
              removed = { fg = colors.coral },
            },
          },
        },
        lualine_x = {
          "diagnostics",
          "selectioncount",
          "searchcount",
        },
        lualine_y = {
          {
            function()
              local m = vim.fn.mode()
              if m == "i" or m == "v" or m == "V" or m == "" then return "" end
              return ""
            end,
            color = { fg = colors.coral, bg = colors.neutral },
            padding = 0,
            separator = "",
          },
          {
            "filetype",
            icon_only = true,
            padding = { left = 1, right = 0 },
          },
          "filename",
        },
        lualine_z = {
          {
            foldername,
            icon = "🗂️",
            separator = { left = "", right = "" },
          },
        },
      },
      inactive_sections = {
        lualine_a = { "filename" },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = { "location" },
      },
      extensions = { "toggleterm", "trouble", "quickfix" },
    })
  end,
}
