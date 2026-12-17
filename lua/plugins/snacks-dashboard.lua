return {
	"folke/snacks.nvim",
	opts = function(_, opts)
		-- Dashboard: frieren.png сверху (через chafa), под ней меню (keys, startup).
		-- Если chafa нет или файла нет — показывается обычный ascii-заголовок.
		opts.dashboard = opts.dashboard or {}
		local image_path = "/home/murcklack/Downloads/frieren.png"

		local has_chafa_and_image = vim.fn.executable("chafa") == 1
			and vim.fn.filereadable(image_path) == 1

		opts.dashboard.sections = {
			{
				section = "terminal",
				cmd = string.format(
					"chafa %s --format symbols --symbols vhalf --size 60x17 --stretch; sleep .1",
					vim.fn.shellescape(image_path)
				),
				height = 17,
				padding = 1,
				enabled = has_chafa_and_image,
			},
			{ section = "keys", gap = 1, padding = 1 },
			{ section = "startup" },
			{
				section = "header",
				enabled = not has_chafa_and_image,
			},
		}
	end,
}
