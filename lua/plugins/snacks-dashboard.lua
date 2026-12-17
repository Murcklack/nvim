return {
	"folke/snacks.nvim",
	opts = function(_, opts)
		-- Dashboard: frieren.png вместо ascii-заголовка, меню (keys, startup)
		-- остаётся на месте. Если chafa нет — показывается обычный заголовок.
		opts.dashboard = opts.dashboard or {}
		local image_path = "/home/murcklack/Downloads/frieren.png"

		-- Убираем дефолтный ascii header
		local sections = opts.dashboard.sections or {}
		opts.dashboard.sections = vim.tbl_filter(function(s)
			return s.section ~= "header"
		end, sections)

		-- Картинка сверху через chafa
		table.insert(opts.dashboard.sections, 1, {
			section = "terminal",
			cmd = string.format(
				"chafa %s --format symbols --symbols vhalf --size 60x17 --stretch; sleep .1",
				vim.fn.shellescape(image_path)
			),
			height = 17,
			padding = 1,
			enabled = function()
				return vim.fn.executable("chafa") == 1 and vim.fn.filereadable(image_path) == 1
			end,
		})

		-- Если chafa недоступен, fallback на обычный ascii header
		table.insert(opts.dashboard.sections, {
			section = "header",
			enabled = function()
				return vim.fn.executable("chafa") ~= 1 or vim.fn.filereadable(image_path) ~= 1
			end,
		})
	end,
}
