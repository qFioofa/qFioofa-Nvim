-- which-key shows a popup of available keybindings as you type a prefix.
-- It auto-discovers any mapping that has a `desc`; the `spec` below only adds
-- human-readable names for the <leader> groups used across this config.
return {
	preset = "modern",
	delay = 300,
	spec = {
		{ "<leader>e", group = "Explorer / Buffers" },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git / Diff / Goto" },
		{ "<leader>h", group = "Git hunks" },
		{ "<leader>c", group = "Code" },
		{ "<leader>C", group = "Confluence" },
		{ "<leader>d", group = "Diagnostics / Debug / Delete" },
		{ "<leader>t", group = "Toggle / Terminal" },
		{ "<leader>k", group = "Keyboard" },
		{ "<leader>j", group = "Java" },
		{ "<leader>J", group = "Jira" },
		{ "<leader>n", group = "Noice" },
		{ "<leader>r", group = "Rename / Ruby" },
		{ "<leader>w", group = "Workspace / Write" },
		{ "<leader>u", group = "UI / Notify" },
		{ "<leader>l", group = "LazyGit" },
		{ "<leader>s", group = "LSP (Saga) / Session" },
		{ "<leader>a", group = "Auto-save" },
		{ "<leader>i", group = "AI / Avante" },
		{ "<leader>p", group = "Python" },
		{ "<leader>y", group = "Yank" },
	},
}
