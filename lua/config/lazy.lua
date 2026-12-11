
-- bootstrap lazyvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- set and global
require("config.global")
require("config.set")

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	checker = { enabled = true },
	defaults = {
		lazy = true,
	},
	performance = {
		cache = {
			enabled = true,
		},
		reset_packpath = true, -- reset the package path to improve startup time
		rtp = {
			reset = true, -- reset the runtime path to $VIMRUNTIME and your config directory
			---@type string[]
			paths = {}, -- add any custom paths here that you want to includes in the rtp
			---@type string[] list any plugins you want to disable here
			disabled_plugins = {
				-- "gzip",
				-- "matchit",
				-- "matchparen",
				-- "netrwPlugin",
				-- "tarPlugin",
				-- "tohtml",
				-- "tutor",
				-- "zipPlugin",
			},
		},
	},
	ui = {
		-- a number <1 is a percentage., >1 is a fixed size
		size = { width = 0.8, height = 0.8 },
		wrap = true, -- wrap the lines in the ui
		-- The border to use for the UI window. Accepts same border values as |nvim_open_win()|.
		border = "none",
		-- The backdrop opacity. 0 is fully opaque, 100 is fully transparent.
		backdrop = 100,
		title = nil, ---@type string only works when border is not "none"
		title_pos = "center", ---@type "center" | "left" | "right"
		-- Show pills on top of the Lazy window
		pills = true, ---@type boolean
		icons = {
			cmd = "🎮", -- Game controller for command
			config = "🔧", -- Wrench for configuration
			event = "🎭", -- Theater masks for event
			ft = "📁", -- Folder for file type
			init = "🧠", -- Brain for initialization
			keys = "🗝️", -- Old key for keys
			plugin = "🧩", -- Puzzle piece for plugin
			runtime = "⚡", -- Lightning bolt for runtime
			require = "🌠", -- Shooting star for require
			source = "💎", -- Gem for source
			start = "🚀", -- Rocket for start (keeping this one as it's already cool)
			task = "✅", -- Check mark for task
			lazy = "🦥", -- Sloth for lazy
			list = {
				"🔹", -- Small blue diamond
				"🔸", -- Small orange diamond
				"🔶", -- Large orange diamond
				"🔷", -- Large blue diamond
			},
		},
		-- leave nil, to automatically select a browser depending on your OS.
		-- If you want to use a specific browser, you can define it here
		browser = nil, ---@type string?
		throttle = 20, -- how frequently should the ui process render events
		custom_keys = {
			-- You can define custom key maps here. If present, the description will
			-- be shown in the help menu.
			-- To disable one of the defaults, set it to false.

			["<localleader>l"] = {
				function(plugin)
					require("lazy.util").float_term({ "lazygit", "log" }, {
						cwd = plugin.dir,
					})
				end,
				desc = "Open lazygit log",
			},

			["<localleader>t"] = {
				function(plugin)
					require("lazy.util").float_term(nil, {
						cwd = plugin.dir,
					})
				end,
				desc = "Open terminal in plugin dir",
			},
		},
	},
})

local winbar = require("config.winbar")
winbar.setup_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("winbar_highlights", { clear = true }),
	callback = winbar.setup_highlights,
})
vim.o.winbar = "%{%v:lua.require('config.winbar').get()%}"
require("config.remap")
require("luasnip.loaders.from_lua").load({ paths = "~/.config/nvim/lua/snippets/" })
