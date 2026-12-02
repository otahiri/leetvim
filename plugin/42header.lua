
vim.pack.add({
	{src = "https://github.com/Diogo-ss/42-header.nvim"},
})

vim.keymap.set("n", "<F1>",
	function ()

		vim.g.user = os.getenv("LOGNAME") or os.getenv("USER")
		vim.g.mail = string.format("%s@student.1337.ma", vim.g.user)
		local header = require("42header")
		header().setup({
			default_map = false,
			auto_update = true,
		})
		local prefix = vim.fn.expand("%:e")
		if prefix == "c" or prefix == "h" then
			vim.cmd("Stdheader")
		else
			vim.cmd("help")
		end
	end,
{desc = "add the stdheader if in a c or h file else trigger the nvim help"})
