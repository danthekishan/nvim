return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	opts = function()
		local theme = require("lualine.themes.catppuccin-nvim")
		for _, mode in pairs(theme) do
			for _, section in pairs(mode) do
				section.bg = "NONE"
			end
		end
		return {
			options = {
				theme = theme,
				icons_enabled = true,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = { statusline = { "dashboard", "lazy" } },
				globalstatus = true,
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch" },
				lualine_c = { { "filename", path = 1 } },
				lualine_x = {
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress" },
				lualine_z = {
					{
						"diagnostics",
						sources = { "nvim_lsp", "nvim_diagnostic" },
						sections = { "error", "warn", "info", "hint" },
						diagnostics_color = {
							error = "DiagnosticError",
							warn = "DiagnosticWarn",
							info = "DiagnosticInfo",
							hint = "DiagnosticHint",
						},
						symbols = { error = "󰅙 ", warn = "󰀦 ", info = "󰋼 ", hint = "󰌵 " },
						colored = true,
						update_in_insert = false,
						always_visible = false,
					},
				},
			},
		}
	end,
}
