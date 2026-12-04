require("session_movement")
require("quick_terminal")

-- session and tab navigation
rex.bind("alt+up", "client.tab.previous")
rex.bind("alt+down", "client.tab.next")
rex.bind("alt+left", "session_previous_first_tab")
rex.bind("alt+right", "session_next_first_tab")

-- per-session floating terminal
rex.bind("alt+f", "session_quick_terminal_toggle")

-- sessions and windows
rex.bind("cmd+n", "session.new")

-- pane navigation
rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("alt+l", "pane.focus", { direction = "right" })

-- pane splitting (mirrors pane navigation)
rex.bind("alt+shift+h", "pane.split", { direction = "left" })
rex.bind("alt+shift+j", "pane.split", { direction = "down" })
rex.bind("alt+shift+k", "pane.split", { direction = "up" })
rex.bind("alt+shift+l", "pane.split", { direction = "right" })
