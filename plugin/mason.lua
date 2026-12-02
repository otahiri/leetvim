vim.pack.add({
	{ src = "https://github.com/mason-org/mason.nvim.git" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig"},
})

require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = {"lua_ls", "bashls",  "rust_analyzer", "qmlls", "clangd", "pyright"},
    	handlers = {
        	function(server_name)
            		require("lspconfig")[server_name].setup({})
        	end,
    	},
})
