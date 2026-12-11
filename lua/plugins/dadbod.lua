return {
	{
		"kristijanhusak/vim-dadbod-ui",
		cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
		ft = { "sql", "mysql", "plsql" },
		dependencies = {
			"tpope/vim-dadbod",
			"kristijanhusak/vim-dadbod-completion",
		},
		init = function()
			-- saved queries / connections live here
			vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
			vim.g.db_ui_use_nerd_fonts = 1
			vim.g.db_ui_show_database_icon = 1
			vim.g.db_ui_force_echo_notifications = 1
			vim.g.db_ui_execute_on_save = 0

			vim.keymap.set("n", "<leader>du", "<cmd>DBUIToggle<cr>", { desc = "🗄️ Toggle DBUI" })
			vim.keymap.set("n", "<leader>df", "<cmd>DBUIFindBuffer<cr>", { desc = "🔍 Find DB Buffer" })
			vim.keymap.set("n", "<leader>da", "<cmd>DBUIAddConnection<cr>", { desc = "➕ Add Connection" })
		end,
	},
}
