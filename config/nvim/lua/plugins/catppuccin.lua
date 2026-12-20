---@type LazySpec
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "macchiato",
      background = { light = "latte", dark = "macchiato" },
      term_colors = true,
      -- Exact palette values from pi-slate (don't apply kitty blue-channel offset).
      kitty = false,
      -- Like pi on a transparent terminal: don't paint base/mantle backgrounds.
      transparent_background = true,
      float = {
        transparent = true,
        solid = false,
      },
      -- Pi slate theme has no italic styling; keep it flat like the TUI.
      styles = {
        comments = {},
        conditionals = {},
      },
      integrations = {
        blink_cmp = { style = "bordered" },
        dap = true,
        dap_ui = true,
        gitsigns = true,
        mason = true,
        mini = { enabled = true },
        neotree = true,
        snacks = true,
        treesitter = true,
        which_key = true,
      },
      custom_highlights = function(colors)
        local peach = colors.peach
        return {
          -- Pi slate's "accent" role maps to peach: headings, links, code, lists
          ["@markup.heading"] = { fg = peach, style = { "bold" } },
          ["@markup.link"] = { fg = peach },
          ["@markup.link.label"] = { fg = peach },
          ["@markup.link.url"] = { fg = colors.overlay1 },
          ["@markup.raw"] = { fg = peach },
          ["@markup.list"] = { fg = peach },
          -- Editor/UI accents (catppuccin defaults these to blue/lavender)
          Directory = { fg = peach },
          Title = { fg = peach, style = { "bold" } },
          CursorLineNr = { fg = peach, style = { "bold" } },
          FloatBorder = { fg = peach, bg = colors.none },
          PmenuBorder = { fg = peach, bg = colors.none },
          PmenuKind = { fg = peach, bg = colors.none },
          PmenuKindSel = { fg = peach, bg = colors.surface0, style = { "bold" } },
          PmenuMatch = { fg = peach, style = { "bold" } },
          PmenuMatchSel = { fg = peach, style = { "bold" } },
          -- Blink completion borders/matches
          BlinkCmpLabelMatch = { fg = peach, style = { "bold" } },
          BlinkCmpMenuBorder = { fg = peach, bg = colors.none },
          BlinkCmpDocBorder = { fg = peach, bg = colors.none },
          BlinkCmpSignatureHelpBorder = { fg = peach, bg = colors.none },
          -- Neo-tree folders/roots
          NeoTreeDirectoryName = { fg = peach },
          NeoTreeDirectoryIcon = { fg = peach },
          NeoTreeRootName = { fg = peach, style = { "bold" } },
          NeoTreeTitleBar = { fg = colors.mantle, bg = peach },
          NeoTreeTabActive = { fg = peach, bg = colors.none, style = { "bold" } },
          -- mini.icons: folder/default icons + blue-category icons
          MiniIconsAzure = { fg = peach },
          MiniIconsBlue = { fg = peach },
          -- Snacks picker/dashboard
          SnacksPickerMatch = { fg = peach, style = { "bold" } },
          SnacksPickerSelected = { fg = peach, bg = colors.surface1, style = { "bold" } },
          SnacksPickerPrompt = { fg = peach },
          SnacksPickerBorder = { fg = peach, bg = colors.none },
          SnacksDashboardHeader = { fg = peach },
          SnacksDashboardDesc = { fg = peach },
          -- Which-key
          WhichKeyGroup = { fg = peach },
          WhichKeyDesc = { fg = colors.text },
        }
      end,
    },
  },
  {
    "AstroNvim/astroui",
    optional = true,
    opts = {
      colorscheme = "catppuccin-macchiato",
      status = {
        colors = {
          normal = "#f5a97f",
          git_branch_fg = "#f5a97f",
        },
      },
    },
  },
}
