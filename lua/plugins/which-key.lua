return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		name = "which-key",
		config = function()
			local wk = require("which-key")

			-- ======================================
			-- WHICH KEY MAPPINGS
			-- ======================================

			wk.add({
				{ "<leader>s", group = "⚡ [S]earch and Replace" },
				{ "<leader>d", group = "🗄️ [D]atabase" },

				-- explorer
				{
					"<leader>e",
					function()
						MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
					end,
					desc = "Explorer",
				},

				-- find
				{ "<leader>f", group = "🔍 [F]ind" },
				-- lsp
				{ "<leader>l", group = "🧠 [L]SP" },

				-- buffer
				{ "<leader>b", group = "📑 [B]uffers" },
				{
					"<leader>bc",
					function()
						local bd = require("mini.bufremove").delete
						if vim.bo.modified then
							local choice =
								vim.fn.confirm(("Save changes to %q?"):format(vim.fn.bufname()), "&Yes\n&No\n&Cancel")
							if choice == 1 then -- Yes
								vim.cmd.write()
								bd(0)
							elseif choice == 2 then -- No
								bd(0, true)
							end
						else
							bd(0)
						end
					end,
					desc = "🗑️ Delete Buffer",
				},
				{
					"<leader>bu",
					function()
						vim.cmd.packadd("nvim.undotree")
						vim.cmd.Undotree()
					end,
					desc = "Undo Tree",
				},
				{ "[b", "<cmd>bprevious<cr>", desc = "Prev Buffer" },
				{ "]b", "<cmd>bnext<cr>", desc = "Next Buffer" },
				{ "<S-h>", "<cmd>bprevious<cr>", desc = "Prev Buffer" },
				{ "<S-l>", "<cmd>bnext<cr>", desc = "Next Buffer" },

				-- extra
				{ "<leader>x", group = "🎉 [X]tra" },
				{ "<leader>xl", ":Lazy<CR>", desc = "🛋️ [L]azy" },
				{ "<leader>xm", ":Mason<CR>", desc = "🧱 [M]ason" },

				-- git
				{ "<leader>g", group = "🎉 [G]it" },
				{
					"<leader>gd",
					function()
						MiniDiff.toggle_overlay()
					end,
					desc = "📝 [D]iff",
				},
			})
		end,
	},
}
