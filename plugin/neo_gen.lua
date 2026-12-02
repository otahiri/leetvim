vim.pack.add({
	{src = "https://github.com/danymat/neogen"},
})

require("neogen").setup({
})

vim.keymap.set('n', "<leader>dd",
	function()
		local neogen = require("neogen")
		neogen.setup({
			snippet_engine = "luasnip",
			languages = {
				python = {
					template = {
						annotation_convention = "google_docstrings",
					}
				}
			}

		})
		neogen.generate()
	end
	, {desc = "Generate [D]ocstring" })
