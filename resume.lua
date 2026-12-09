-- Temporary workaround until OpenCode supports native OSC 7577 resume reporting
-- OpenCode: matches initial `opencode` AND resumed `opencode -c`
rex.set("resume.trust.opencode_detect", {
	command = { "opencode" },
	run = { "opencode", "-c" },
	detect = true,
})

rex.set("resume.trust.opencode_continued", {
	command = { "opencode", "-c" },
	detect = true,
})

-- Temporary workaround until OpenCode supports native OSC 7577 resume reporting
-- Neovim: matches initial `nvim` AND resumed `nvim -c "lua ..."`
local nvim_resume = {
	"nvim",
	"-c",
	"lua vim.schedule(function() require('persistence').load({last = true}) end)",
}

rex.set("resume.trust.nvim_detect", {
	command = { "nvim" },
	run = nvim_resume,
	detect = true,
})

rex.set("resume.trust.nvim_continued", {
	command = nvim_resume,
	detect = true,
})
