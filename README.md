# noctalia.nvim

A Neovim colorscheme that reads its palette directly from Noctalia's generated color file.

By default, the theme loads:

```text
~/.config/noctalia/colors.json
```

If that file is unavailable, it falls back to the bundled Noctalia palette so the plugin still works on systems without Noctalia installed.

## Installation

### lazy.nvim

```lua
{
  "keremimo/noctalia.nvim",
  main = "noctalia",
  lazy = false,
  priority = 1000,
  opts = {
    palette_path = vim.fn.expand("~/.config/noctalia/colors.json"),
    transparent = false,
  },
  config = function(_, opts)
    require("noctalia").setup(opts)
    vim.cmd.colorscheme("noctalia")
  end,
}
```

### AstroNvim

```lua
return {
  {
    "keremimo/noctalia.nvim",
    main = "noctalia",
    lazy = false,
    priority = 1000,
    opts = {
      palette_path = vim.fn.expand("~/.config/noctalia/colors.json"),
    },
  },
  {
    "AstroNvim/astroui",
    opts = {
      colorscheme = "noctalia",
    },
  },
}
```

## Options

```lua
require("noctalia").setup({
  palette_path = nil, -- defaults to ~/.config/noctalia/colors.json
  transparent = false,
  dim_inactive = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
  },
})
```

## Commands

`:NoctaliaReload` reloads the colorscheme from the Noctalia palette file.

`:NoctaliaPalette` prints the palette source currently being used.

## Lualine

```lua
require("lualine").setup({
  options = {
    theme = "noctalia",
  },
})
```
