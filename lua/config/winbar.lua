-- ~/.config/nvim/lua/my_winbar.lua
local M = {}

function M.get()
	local buf = vim.api.nvim_get_current_buf()
	local bufname = vim.api.nvim_buf_get_name(buf)

	-- Skip for certain filetypes
	local filetype = vim.bo[buf].filetype
	if filetype == "help" or filetype == "terminal" or filetype == "NvimTree" or bufname == "" then
		return ""
	end

	-- Get filename with icon using mini.icons
	local filename = vim.fn.fnamemodify(bufname, ":t")
	if filename == "" then
		filename = "[No Name]"
	end

	-- Get file icon using mini.icons
	local has_mini_icons, mini_icons = pcall(require, "mini.icons")
	local icon = ""
	if has_mini_icons then
		local file_icon, icon_hl, _ = mini_icons.get("file", filename)
		if file_icon then
			icon = "%#" .. icon_hl .. "#" .. file_icon .. " %*"
		end
	end

	-- Check if modified
	local modified = vim.bo[buf].modified and "%#WinBarModified# ●%*" or ""

	local counts = vim.diagnostic.count(buf)
	local severity = vim.diagnostic.severity
	local error_count = counts[severity.ERROR] or 0
	local warn_count = counts[severity.WARN] or 0
	local info_count = counts[severity.INFO] or 0
	local hint_count = counts[severity.HINT] or 0
	local highest_severity
	if error_count > 0 then
		highest_severity = "error"
	elseif warn_count > 0 then
		highest_severity = "warn"
	elseif info_count > 0 then
		highest_severity = "info"
	elseif hint_count > 0 then
		highest_severity = "hint"
	end

	-- Choose filename highlight based on severity
	local filename_hl = "WinBarFilename"
	if highest_severity == "error" then
		filename_hl = "WinBarFilenameError"
	elseif highest_severity == "warn" then
		filename_hl = "WinBarFilenameWarn"
	elseif highest_severity == "info" then
		filename_hl = "WinBarFilenameInfo"
	elseif highest_severity == "hint" then
		filename_hl = "WinBarFilenameHint"
	end

	-- Build diagnostic string with colors
	local diag_str = ""
	if error_count > 0 then
		diag_str = diag_str .. "%#WinBarError# " .. error_count .. "%*"
	end
	if warn_count > 0 then
		diag_str = diag_str .. "%#WinBarWarn# " .. warn_count .. "%*"
	end
	if info_count > 0 then
		diag_str = diag_str .. "%#WinBarInfo# " .. info_count .. "%*"
	end
	if hint_count > 0 then
		diag_str = diag_str .. "%#WinBarHint# " .. hint_count .. "%*"
	end

	-- Add some padding and separators
	local separator = diag_str ~= "" and " │ " or ""

	return " " .. icon .. "%#" .. filename_hl .. "#" .. filename:gsub("%%", "%%%%") .. "%*" .. modified .. separator .. diag_str .. " "
end

-- Set up highlight groups
function M.setup_highlights()
	local groups = {
		WinBarFilename = "Normal",
		WinBarFilenameError = "DiagnosticError",
		WinBarFilenameWarn = "DiagnosticWarn",
		WinBarFilenameInfo = "DiagnosticInfo",
		WinBarFilenameHint = "DiagnosticHint",
		WinBarModified = "DiagnosticWarn",
		WinBarError = "DiagnosticError",
		WinBarWarn = "DiagnosticWarn",
		WinBarInfo = "DiagnosticInfo",
		WinBarHint = "DiagnosticHint",
	}
	for name, source in pairs(groups) do
		local highlight = vim.api.nvim_get_hl(0, { name = source, link = false })
		vim.api.nvim_set_hl(0, name, { fg = highlight.fg, bold = true })
	end
end

return M
