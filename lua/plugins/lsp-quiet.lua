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
	-- Страховка: отключаем все источники плашек после полной загрузки плагинов.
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

					-- 2. Полностью убираем возможность показать плашку диагностики
					vim.diagnostic.open_float = function() end

					-- 3. Глушим все глобальные LSP-хендлеры сообщений (Pyright и др.)
					vim.lsp.handlers["window/showMessage"] = function() end
					vim.lsp.handlers["window/logMessage"] = function() end

					-- 4. Отключаем LSP-поп-апы в noice.nvim
					local ok, noice = pcall(require, "noice")
					if ok then
						noice.config.options.lsp = noice.config.options.lsp or {}
						noice.config.options.lsp.message = { enabled = false }
						noice.config.options.lsp.hover = { enabled = false }
						noice.config.options.lsp.signature = { enabled = false }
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
