return {
	auto_reload_on_write = true,
	sync_root_with_cwd = true,
	disable_netrw = true,
	hijack_netrw = true,
	open_on_tab = false,
	hijack_cursor = false,
	filesystem_watchers = {
		enable = true,
	},
	hijack_directories = {
		enable = true,
		auto_open = true,
	},
	filters = {
		dotfiles = false,
		git_ignored = true,
		-- Toggle with `G` in the tree to show only files with git changes.
		git_clean = false,
	},
	diagnostics = {
		enable = false,
		show_on_dirs = false,
		icons = {
			hint = "",
			info = "",
			warning = "",
			error = "",
		},
	},
	update_focused_file = {
		enable = true,
		update_root = {
			enable = true,
			ignore_list = {},
		},
	},
	git = {
		enable = true,
		ignore = true,
		show_on_dirs = true,
		show_on_open_dirs = true,
		timeout = 500,
	},
	modified = {
		enable = true,
		show_on_dirs = true,
		show_on_open_dirs = true,
	},
	renderer = {
		highlight_git = "all",
		highlight_modified = "icon",
		full_name = true,
		root_folder_label = ":t",
		indent_width = 2,
		group_empty = true,
		special_files = {
			"README.md",
			"Makefile",
			"MAKEFILE",
			"package.json",
		},
		symlink_destination = true,
		indent_markers = {
			enable = true,
			icons = {
				corner = "└",
				edge = "│",
				item = "│",
				bottom = "─",
				none = " ",
			},
		},
		icons = {
			git_placement = "right_align",
			modified_placement = "right_align",
			diagnostics_placement = "right_align",
			show = {
				file = true,
				folder = true,
				folder_arrow = true,
				git = true,
				modified = true,
			},
			glyphs = {
				default = "",
				symlink = "",
				modified = "●",
				bookmark = "",
				git = {
					unstaged = "",
					staged = "",
					unmerged = "",
					renamed = "",
					untracked = "",
					deleted = "",
					ignored = "",
				},
				folder = {
					default = "",
					arrow_closed = "›",
					arrow_open = "⌄",
					open = "",
					empty = "",
					empty_open = "",
					symlink = "",
					symlink_open = "",
				},
			},
		},
	},
	actions = {
		change_dir = {
			enable = true,
			global = false,
		},
		open_file = {
			quit_on_open = false,
			resize_window = true,
			window_picker = {
				enable = true,
			},
		},
	},
	view = {
		width = { min = 25, max = 45, padding = 1 },
		number = false,
		relativenumber = true,
		signcolumn = "yes",
		side = "left",
		preserve_window_proportions = true,
	},
}
