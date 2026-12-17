return {
	-- Отключить всплывающие плашки диагностик Pyright/LSP.
	-- Подчёркивание ошибок и значки в колонке номеров оставляем.
	{
		"neovim/nvim-lspconfig",
		opts = {
			diagnostics = {
				virtual_text = false,
				float = false,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.HINT] = " ",
						[vim.diagnostic.severity.INFO] = " ",
					},
				},
			},
		},
	},
	-- Страховка: применяем после загрузки всех плагинов, чтобы LazyVim или extra
	-- не перезаписали float/virtual_text. Работает в том числе для .ipynb.
	{
		dir = vim.fn.stdpath("config"),
		name = "lsp-quiet-final",
		lazy = false,
		priority = 9999,
		config = function()
			vim.api.nvim_create_autocmd("VimEnter", {
				once = true,
				callback = function()
					vim.diagnostic.config({
						virtual_text = false,
						float = false,
						underline = true,
						update_in_insert = false,
						severity_sort = true,
						signs = {
							text = {
								[vim.diagnostic.severity.ERROR] = " ",
								[vim.diagnostic.severity.WARN] = " ",
								[vim.diagnostic.severity.HINT] = " ",
								[vim.diagnostic.severity.INFO] = " ",
							},
						},
					})
				end,
			})
		end,
	},
}
