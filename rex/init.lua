require("navigation")
require("golden")

rex.bind("cmd+[", "client.tab.previous")
rex.bind("cmd+]", "client.tab.next")
rex.bind("shift+cmd+[", "client.tab.move.backward")
rex.bind("shift+cmd+]", "client.tab.move.forward")
