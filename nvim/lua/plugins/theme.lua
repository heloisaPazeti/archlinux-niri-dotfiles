return {
	"rebelot/kanagawa.nvim",
	name = "kanagawa",
	config = function()
        require("kanagawa").setup({
            transparent = true,
        })
		vim.cmd.colorscheme("kanagawa")
        vim.api.nvim_set_hl(0, "LineNr", { bg = "none" })
        vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
	end,
}
