local go_back = true

rex.action({
	name = "toggle_last",
	title = "Toggle Last Screen",
	run = function()
		rex.client.queue(go_back and "client.navigate.back" or "client.navigate.forward")
		go_back = not go_back
	end,
})

rex.bind("alt+tab", "toggle_last")
