return {
	-- Отключить все источники всплывающих плашек диагностик Pyright/LSP.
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
	-- Страховка: отключаем плашки после полной загрузки всех плагинов (VimEnter),
	-- чтобы LazyVim, noice.nvim и extras не перезаписали наши настройки.
	{
		dir = vim.fn.stdpath("config"),
		name = "lsp-quiet-final",
		lazy = false,
		priority = 10000,
		config = function()
			vim.api.nvim_create_autocmd("VimEnter", {
				once = true,
				callback = function()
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

					-- 2. Глушим глобальные LSP-хендлеры сообщений (от Pyright и других серверов)
					vim.lsp.handlers["window/showMessage"] = function() end
					vim.lsp.handlers["window/logMessage"] = function() end

					-- 3. Отключаем LSP-поп-апы в noice.nvim (message, hover, signature)
					local ok, noice = pcall(require, "noice")
					if ok then
						noice.config.options.lsp = noice.config.options.lsp or {}
						noice.config.options.lsp.message = { enabled = false }
						noice.config.options.lsp.hover = { enabled = false }
						noice.config.options.lsp.signature = { enabled = false }
						-- Убираем маршруты noice для LSP-событий
						local routes = noice.config.options.routes or {}
						local filtered = {}
						for _, r in ipairs(routes) do
							local f = r.filter
							if not (f and f.event == "lsp") then
								table.insert(filtered, r)
							end
						end
						noice.config.options.routes = filtered
					end
				end,
			})
		end,
	},
}
