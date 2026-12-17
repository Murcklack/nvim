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
		priority = 10000,
		config = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				once = true,
				callback = function()
					-- Диагностики: без плашек, без inline-текста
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

					-- noice.nvim перехватывает LSP-уведомления и показывает поп-апом.
					-- Отключаем его LSP-хендлеры и глобальный хендлер showMessage.
					local ok, noice = pcall(require, "noice")
					if ok then
						noice.config.options.lsp = noice.config.options.lsp or {}
						noice.config.options.lsp.message = { enabled = false }
						noice.config.options.lsp.hover = { enabled = false }
						noice.config.options.lsp.signature = { enabled = false }
					end
					vim.lsp.handlers["window/showMessage"] = function() end
					vim.lsp.handlers["window/logMessage"] = function() end
				end,
			})
		end,
	},
}
