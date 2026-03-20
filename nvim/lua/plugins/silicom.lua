return {
	"michaelrommel/nvim-silicon",
	lazy = true,
	cmd = "Silicon",
	config = function()
		require("silicon").setup({
			theme = "Dracula",
			output = string.format(
				"%s/silicon_nvim %s.png",
				vim.fn.expand("~/Pictures/Screenshots"),
				os.date("%Y-%m-%d %H-%M-%S")
			),
		})
	end,
}
