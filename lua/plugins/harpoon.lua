return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{
			"ga",
			function()
				require("harpoon"):list():add()
			end,
			desc = "🎣 Harpoon Mark Add",
		},
		{
			"gH",
			function()
				local harpoon = require("harpoon")
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end,
			desc = "🎣 Harpoon List",
		},
	},
	config = function()
		require("harpoon").setup({})
	end,
}
