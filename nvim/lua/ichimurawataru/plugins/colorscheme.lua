local theme = "github_dark_default"

local explorer_groups = {
  SnacksPickerDir = { link = "Comment" },
  SnacksExplorerFolderIcon = { link = "Directory" },
  SnacksExplorerFolderName = { link = "Directory" },
  SnacksExplorerBreadcrumbPrefix = { link = "DiagnosticInfo" },
  SnacksExplorerBreadcrumbDir = { link = "SnacksExplorerFolderName" },
  SnacksExplorerBreadcrumbSep = { link = "Comment" },
}

local function setup_theme(plugin, opts)
  require(plugin.main).setup(opts)
  if not plugin.lazy then
    vim.cmd.colorscheme(theme)
  end
end

return {
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    main = "github-theme",
    lazy = not vim.startswith(theme, "github_"),
    priority = 1000,
    config = setup_theme,
    opts = {
      options = {
        darken = { floats = false },
      },
      palettes = {
        -- GitHub Primer Dark: fgColor-default and fgColor-muted.
        github_dark_default = {
          fg = { default = "#F0F6FC", muted = "#9198A1" },
        },
      },
      groups = {
        all = explorer_groups,
        github_dark_default = {
          SnacksExplorerFolderIcon = { fg = "palette.fg.muted" },
          SnacksExplorerFolderName = { fg = "palette.fg.default" },
        },
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    main = "tokyonight",
    lazy = not vim.startswith(theme, "tokyonight"),
    priority = 1000,
    config = setup_theme,
    opts = {
      styles = { sidebars = "normal", floats = "normal" },
      on_highlights = function(highlights)
        for group, value in pairs(explorer_groups) do
          highlights[group] = value
        end
      end,
    },
  },
}
