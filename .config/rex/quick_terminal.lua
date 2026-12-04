-- Per-session quick terminal: one floating fish pane per session. Hiding detaches it, so
-- it keeps running out of sight and can reappear over whichever tab you're on.
local LABEL = "quick-terminal"
local BOUNDS = { 0.1, 0.1, 0.8, 0.8 } -- x, y, w, h as fractions of the tab

rex.action({
	name = "session_quick_terminal_toggle",
	title = "Toggle Session Quick Terminal",
	run = function(ctx)
		-- rex.session calls return nil and an error instead of raising; assert surfaces it.
		local here, quick
		for _, b in ipairs(assert(rex.session.list_blocks({})).blocks) do
			if b.block_id == ctx.block_id then
				here = b
			end
			if b.label == LABEL then
				quick = b
			end
		end

		if quick == nil then
			local p = rex.block.call("com.superlogical.terminal", "process", { block_id = here.block_id })
			assert(rex.session.new_layer({
				window_id = here.window_id,
				bounds = BOUNDS,
				focus = true,
				layout = rex.layout.block({
					flavor = "com.superlogical.terminal.shell",
					label = LABEL,
					options = { command = { "fish" }, cwd = p and p.foreground and p.foreground.cwd },
				}),
			}))
		elseif quick.window_id == here.window_id then -- a hidden pane has no window
			assert(rex.session.detach_block({ block_id = quick.block_id }))
		else
			-- Rex can only float a pane that's in a layout, so place it beside this one first.
			assert(rex.session.move_block({ block_id = quick.block_id, anchor_block_id = here.block_id }))
			assert(rex.session.float_block({ block_id = quick.block_id, bounds = BOUNDS }))
			assert(rex.session.focus_block({ block_id = quick.block_id }))
		end
	end,
})
