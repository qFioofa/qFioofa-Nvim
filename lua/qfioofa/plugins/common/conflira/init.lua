-- Jira + Confluence client (upstream: `api/3` + ADF, Cloud only).
--
-- The local fork at ~/conflira.nvim (branch `dc`) adds Data Center support:
-- Bearer PAT auth, Jira `/rest/api/2` and Confluence `/rest/api` (v1). Without
-- that checkout the upstream plugin is used as-is and only Cloud works. See
-- "Known issues" in AGENTS.md for what still differs on Data Center.
local fork = vim.fn.expand("~/conflira.nvim")

local function config()
	if vim.fn.executable("curl") ~= 1 then
		vim.notify(
			"conflira: `curl` is required for the Atlassian REST API",
			vim.log.levels.WARN
		)
		return
	end

	-- Reads ATLASSIAN_ENV_FILE before the plugin modules load, because they
	-- capture credentials and the deployment from `vim.env` at require time.
	local opts = require("qfioofa.plugins.common.conflira.options")

	local ok_jira, jira = pcall(require, "jira-interface")
	if ok_jira then
		jira.setup(opts.jira)
	end

	local ok_conf, confluence = pcall(require, "confluence-interface")
	if ok_conf then
		confluence.setup(opts.confluence)
	end

	if not ok_jira and not ok_conf then
		vim.notify("conflira: plugin modules not found", vim.log.levels.ERROR)
	end
end

local spec = {
	"FoamScience/conflira.nvim",
	name = "conflira.nvim",
	dependencies = { "folke/snacks.nvim" },
	keys = require("qfioofa.plugins.common.conflira.keymaps"),
	config = config,
}

if vim.fn.isdirectory(fork) == 1 then
	-- `dir` is honoured by both backends: lazy.nvim loads the checkout in place,
	-- the pack backend clones it instead of the upstream URL.
	spec.dir = fork
	spec.branch = "dc"
end

return spec
