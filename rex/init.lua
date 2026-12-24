require("navigation")
require("golden")

rex.bind("cmd+[", "client.tab.previous")
rex.bind("cmd+]", "client.tab.next")
rex.bind("shift+cmd+[", "client.tab.move.backward")
rex.bind("shift+cmd+]", "client.tab.move.forward")

-- Rex's own Pi rule only covers ~/.pi/agent. Pi adds --agent-dir for any other folder.
rex.set("resume.trust.pi_config", {
	command = { "pi", "--agent-dir", "/Users/martin.dimitrov/.config/agents/pi", "--session", rex.match.uuid },
})
