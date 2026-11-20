-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

-- Floats keep blink's border foreground on NormalFloat's background
local float = { bg = "darker_black" }
local float_border = { fg = "grey_fg", bg = "darker_black" }

M.base46 = {
	theme = "everblush",
  integrations = { "neogit" },

	hl_override = {
		Comment = { italic = true },
		["@comment"] = { italic = true },

		-- Hover docs use these; blink's menu, docs and signature help are styled like them
		FloatBorder = float_border,
		BlinkCmpMenu = float,
		BlinkCmpMenuBorder = float_border,
		BlinkCmpDoc = float,
		BlinkCmpDocBorder = float_border,
		BlinkCmpSignatureHelp = float,
		BlinkCmpSignatureHelpBorder = float_border,
	},

	-- llama.vim's ghost text, like blink's, and its stats after it
	hl_add = {
		llama_hl_fim_hint = { fg = "grey_fg" },
		llama_hl_fim_info = { fg = "grey" },

    -- tiny-cmdline follows telescope's prompt title and is styled like other floats
    TinyCmdlineTitle = { link = "TelescopePromptTitle" },
    TinyCmdlineNormal = { link = "NormalFloat" },
    TinyCmdlineBorder = { link = "FloatBorder" },
	},
}

M.ui = {
  cmp = {
    icons_left = true,
  }
}

return M
