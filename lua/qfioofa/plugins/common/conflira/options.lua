-- Credentials never live in this repository: they come from the environment.
-- Export them in the shell, or point ATLASSIAN_ENV_FILE at a KEY=VALUE file
-- (the local ruby-jira-mcp bridge already keeps one). Keys already present in
-- the environment always win, so sourcing the file can never override a shell.
--
-- Only Atlassian keys are copied out of the file: a shared `.env` also holds
-- unrelated secrets (Rails SECRET_KEY_BASE, admin passwords) and nvim's
-- environment is inherited by every LSP and shell it spawns.
local ALLOWED = {
	PROJECT = true,
	CLD_SPACE = true,
	JIRA_URL = true,
	JIRA_BASE_URL = true,
	JIRA_EMAIL = true,
	JIRA_API_TOKEN = true,
	JIRA_PAT = true,
	JIRA_PROJECT = true,
	JIRA_DEPLOYMENT = true,
	CONFLUENCE_URL = true,
	CONFLUENCE_BASE_URL = true,
	CONFLUENCE_EMAIL = true,
	CONFLUENCE_API_TOKEN = true,
	CONFLUENCE_PAT = true,
	CONFLUENCE_SPACE = true,
}

local function allowed(key)
	return ALLOWED[key] == true or key:match("^ATLASSIAN_") ~= nil
end

local function load_env_file(path)
	if not path or path == "" then
		return
	end
	local file = io.open(vim.fn.expand(path), "r")
	if not file then
		vim.notify(
			"conflira: cannot read ATLASSIAN_ENV_FILE",
			vim.log.levels.WARN
		)
		return
	end
	for line in file:lines() do
		local key, value = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
		if
			key
			and value
			and value ~= ""
			and allowed(key)
			and vim.env[key] == nil
		then
			value = value:gsub('^"(.+)"$', "%1"):gsub("^'(.+)'$", "%1")
			vim.env[key] = value
		end
	end
	file:close()
end

load_env_file(vim.env.ATLASSIAN_ENV_FILE)

-- The plugin reads the rest from the environment itself:
--   JIRA_URL | JIRA_BASE_URL, JIRA_EMAIL, JIRA_API_TOKEN | JIRA_PAT
--   CONFLUENCE_URL | CONFLUENCE_BASE_URL, CONFLUENCE_PAT, CLD_SPACE
--   JIRA_DEPLOYMENT=dc  or  ATLASSIAN_DEPLOYMENT=dc   (Bearer PAT, api/2)
-- JIRA_PROJECT / CONFLUENCE_SPACE are optional defaults. `PROJECT` and
-- `CLD_SPACE` are the names the local ruby-jira-mcp bridge already uses, so a
-- shared env file works without duplicating keys.
return {
	jira = {
		default_project = vim.env.JIRA_PROJECT or vim.env.PROJECT or "",
		-- Issues and pages open in a centered float; `q`/`<Esc>` closes it and the
		-- buffer survives, so the same issue reopens instantly. Any other mode
		-- ("buffer", "vsplit", "split", "tab") is still accepted.
		display = { mode = "float", width = "88%", height = "86%" },
	},
	confluence = {
		default_space = vim.env.CONFLUENCE_SPACE or vim.env.CLD_SPACE or "",
		display = { mode = "float", width = "88%", height = "86%" },
	},
}
