return {
	-- ruff + pyright LSP configuration for Python and ipynb notebooks
	{
		"neovim/nvim-lspconfig",
		opts = function(_, opts)
			opts.servers = opts.servers or {}

			-- Ruff LSP server (lint + format)
			-- Uses `ruff server` command, finds project root via pyproject.toml / .git
			opts.servers.ruff = {
				mason = true,
				filetypes = { "python", "ipynb" },
				root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
				init_options = {
					settings = {
						args = {},
					},
				},
			}

			-- Pyright: use ruff for linting/imports, pyright for type checking
			opts.servers.pyright = vim.tbl_deep_extend("force", opts.servers.pyright or {}, {
				mason = true,
				filetypes = { "python", "ipynb" },
				root_markers = { "pyproject.toml", "setup.py", "setup.cfg", ".git" },
				settings = {
					pyright = {
						disableOrganizeImports = true, -- let ruff handle imports
					},
					python = {
						analysis = {
							ignore = { "*" },
						},
					},
				},
			})

			return opts
		end,
	},

	-- conform.nvim: ruff as formatter for python and ipynb
	{
		"stevearc/conform.nvim",
		opts = function(_, opts)
			opts.formatters_by_ft = opts.formatters_by_ft or {}
			opts.formatters_by_ft.python = { "ruff" }
			opts.formatters_by_ft.ipynb = { "ruff" }

			-- LazyVim handles format_on_save automatically
			return opts
		end,
	},
}
