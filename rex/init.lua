require("navigation")
require("golden")

rex.bind("cmd+[", "client.tab.previous")
rex.bind("cmd+]", "client.tab.next")
rex.bind("shift+cmd+[", "client.tab.move.backward")
rex.bind("shift+cmd+]", "client.tab.move.forward")
-- Maximize the focused pane, press again to restore the layout
rex.bind("shift+cmd+o", "pane.zoom")

-- Rex's own Pi rule only covers ~/.pi/agent. Pi adds --agent-dir for any other folder.
rex.set("resume.trust.pi_config", {
	command = { "pi", "--agent-dir", os.getenv("HOME") .. "/.config/agents/pi", "--session", rex.match.uuid },
})
