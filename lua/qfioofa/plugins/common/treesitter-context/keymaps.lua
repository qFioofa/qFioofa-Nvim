-- Toggle the sticky top context window (treesitter-context).
return {
	{
		"<leader>.",
		function()
			require("treesitter-context").toggle()
		end,
		mode = "n",
		desc = "Toggle top context",
	},
}
