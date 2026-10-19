-- Python development setup.
-- The heavy lifting comes from LazyVim extras enabled in lazyvim.json:
--   lang.python (pyright + ruff LSP, venv-selector, neotest-python, dap-python)
--   lang.toml, dap.core, test.core
-- This file only tweaks those defaults and adds a few run helpers.

-- Pick the interpreter of the active venv, then a local .venv, then system python3.
local function python_bin()
	if vim.env.VIRTUAL_ENV then
		return vim.env.VIRTUAL_ENV .. "/bin/python"
	end
	local venv = vim.fs.find({ ".venv", "venv" }, { path = vim.fn.expand("%:p:h"), upward = true, type = "directory" })[1]
	if venv and vim.uv.fs_stat(venv .. "/bin/python") then
		return venv .. "/bin/python"
	end
	return "python3"
end

local function run_file(args)
	vim.cmd("silent! write")
	local cmd = { python_bin(), vim.fn.expand("%:p") }
	vim.list_extend(cmd, args or {})
	Snacks.terminal(cmd, { cwd = LazyVim.root(), interactive = false, auto_close = false })
end

return {
	-- Make sure the language tools and the debugger are installed by Mason.
	{
		"mason-org/mason.nvim",
		opts = { ensure_installed = { "pyright", "ruff", "debugpy" } },
	},

	-- Extra treesitter parsers for Python projects.
	{
		"nvim-treesitter/nvim-treesitter",
		opts = { ensure_installed = { "python", "toml", "requirements", "rst", "ninja" } },
	},

	-- Pyright settings (ruff handles linting/formatting, pyright handles types).
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				pyright = {
					settings = {
						python = {
							analysis = {
								typeCheckingMode = "standard",
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
								diagnosticMode = "openFilesOnly",
							},
						},
					},
				},
			},
		},
	},

	-- Format with ruff: fix lint issues, sort imports, then format.
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = {
				python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
			},
		},
	},

	-- Use pytest and let the debugger step into library code.
	{
		"nvim-neotest/neotest",
		opts = {
			adapters = {
				["neotest-python"] = {
					runner = "pytest",
					dap = { justMyCode = false },
				},
			},
		},
	},

	-- Run helpers (only active in Python buffers).
	{
		"folke/snacks.nvim",
		keys = {
			{ "<leader>r", "", desc = "+run (python)", ft = "python" },
			{ "<leader>rr", function() run_file() end, desc = "Run File", ft = "python" },
			{
				"<leader>ra",
				function()
					local input = vim.fn.input("Args: ")
					run_file(vim.split(input, " ", { trimempty = true }))
				end,
				desc = "Run File with Args",
				ft = "python",
			},
			{
				"<leader>rp",
				function() Snacks.terminal({ python_bin() }, { cwd = LazyVim.root() }) end,
				desc = "Python REPL",
				ft = "python",
			},
		},
	},
}
