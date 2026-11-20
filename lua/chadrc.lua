-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "everblush",
  integrations = { "neogit" },

	hl_override = {
		Comment = { italic = true },
		["@comment"] = { italic = true },
	},

	-- llama.vim's ghost text, like blink's, and its stats after it
	hl_add = {
		llama_hl_fim_hint = { fg = "grey_fg" },
		llama_hl_fim_info = { fg = "grey" },

    -- tiny-cmdline follows telescope's prompt title and blink's menu border
    TinyCmdlineTitle = { link = "TelescopePromptTitle" },
    TinyCmdlineBorder = { link = "BlinkCmpMenuBorder" },

    -- Default floats use the blink's menu border
    FloatBorder = { link = "BlinkCmpMenuBorder" },
	},
}

M.ui = {
  cmp = {
    icons_left = true,
  }
}

return M
