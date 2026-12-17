return {
	-- Отключить всплывающие плашки диагностик Pyright/LSP.
	-- Подчёркивание ошибок и значки в колонке номеров оставляем,
	-- а плашка-окно снизу справа и inline-текст убираем.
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
	-- Страховка: применяем настройки диагностики после загрузки всех плагинов,
	-- чтобы LazyVim или какой-то extra не перезаписал float/virtual_text.
	{
		dir = vim.fn.stdpath("config"),
		name = "lsp-quiet",
		lazy = false,
		priority = 9000,
		config = function()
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
	},
}
