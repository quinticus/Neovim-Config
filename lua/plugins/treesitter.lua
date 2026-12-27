return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
	opts = {
		indent = { enable = true },
		highlight = { enable = true },
		folds = { enable = true },
		ensure_insalled = {
			"lua", "luadoc", "luap", -- im taking whatever says lua
			"python",
			"markdown", "markdown_inline",
			"toml", "yaml", "json", "xml", "html"
		}
	}
}
