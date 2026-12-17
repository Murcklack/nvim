return {
	-- Полное отключение всплывающих плашек диагностик Pyright/LSP.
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
	-- Страховка: отключаем ВСЕ источники плашек сразу и повторно на VeryLazy,
	-- после полной загрузки LazyVim, noice.nvim и всех extras.
	{
		dir = vim.fn.stdpath("config"),
		name = "lsp-quiet-final",
		lazy = false,
		priority = 10000,
		config = function()
			local function quiet()
				-- 1. Диагностики: без плашек, без inline-текста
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

				-- 2. Полностью убираем функцию показа плашки диагностики
				vim.diagnostic.open_float = function() end

				-- 3. Глушим все глобальные LSP-хендлеры сообщений (Pyright и др.)
				vim.lsp.handlers["window/showMessage"] = function() end
				vim.lsp.handlers["window/logMessage"] = function() end

				-- 4. Отключаем уведомления noice.nvim
				local ok, noice = pcall(require, "noice")
				if ok then
					noice.config.options.lsp = noice.config.options.lsp or {}
					noice.config.options.lsp.message = { enabled = false }
					noice.config.options.lsp.hover = { enabled = false }
					noice.config.options.lsp.signature = { enabled = false }
					noice.config.options.notify = { enabled = false }
					noice.config.options.routes = {}
				end

				-- 5. Глушим vim.notify полностью
				vim.notify = function() end
			end

			-- Применяем сразу при загрузке плагина
			quiet()

			-- И ещё раз на VeryLazy, когда все плагины LazyVim уже загружены
			vim.api.nvim_create_autocmd("VeryLazy", {
				once = true,
				callback = quiet,
			})
		end,
	},
}
