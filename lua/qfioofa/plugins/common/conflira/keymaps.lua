-- Uppercase prefixes keep the existing <leader>j (Java) and <leader>c (Code)
-- groups untouched. Rich-text writes (edit/create/comment) are not bound on
-- purpose: on Data Center they are refused until ADF→wiki conversion lands.
return {
	{
		"<leader>JJ",
		"<cmd>JiraSearch<cr>",
		desc = "Jira: поиск задач",
	},
	{
		"<leader>Jb",
		"<cmd>JiraBoard<cr>",
		desc = "Jira: доска моей работы",
	},
	{
		"<leader>Jv",
		"<cmd>JiraView<cr>",
		desc = "Jira: открыть задачу",
	},
	{
		"<leader>Jt",
		"<cmd>JiraTransition<cr>",
		desc = "Jira: сменить статус",
	},
	{
		"<leader>Jr",
		"<cmd>JiraRefresh<cr>",
		desc = "Jira: обновить кеш",
	},
	{
		"<leader>Jq",
		"<cmd>JiraQueue<cr>",
		desc = "Jira: очередь офлайн-правок",
	},
	{
		"<leader>Js",
		"<cmd>JiraStatus<cr>",
		desc = "Jira: статус соединения",
	},

	{
		"<leader>Cc",
		"<cmd>ConfluenceSearch<cr>",
		desc = "Confluence: поиск страниц",
	},
	{
		"<leader>Cs",
		"<cmd>ConfluenceSpaces<cr>",
		desc = "Confluence: пространства",
	},
	{
		"<leader>Cp",
		"<cmd>ConfluencePages<cr>",
		desc = "Confluence: страницы пространства",
	},
	{
		"<leader>Cr",
		"<cmd>ConfluenceRecent<cr>",
		desc = "Confluence: недавние страницы",
	},
	{
		"<leader>Cq",
		"<cmd>ConfluenceSearchCQL<cr>",
		desc = "Confluence: поиск по CQL",
	},
	{
		"<leader>Cn",
		"<cmd>ConfluenceCreate<cr>",
		desc = "Confluence: новая страница",
	},
	{
		"<leader>CR",
		"<cmd>ConfluenceRefresh<cr>",
		desc = "Confluence: обновить кеш",
	},
	{
		"<leader>CS",
		"<cmd>ConfluenceStatus<cr>",
		desc = "Confluence: статус соединения",
	},
}
