local function select_session_first_tab(step)
	return function(ctx)
		local list, err = rex.call("session.list")
		if list == nil then
			error(err, 0)
		end
		local sessions = list.sessions or {}
		if #sessions < 2 then
			return
		end
		for i, s in ipairs(sessions) do
			if s.session_id == ctx.session_id then
				local target = sessions[(i - 1 + step) % #sessions + 1].session_id
				local r, rerr = rex.call(
					"target.resolve",
					{ kinds = { "window" }, queries = { "1" }, scope = { session = target } }
				)
				if r == nil then
					error(rerr, 0)
				end
				local first = r.results[1].target
				rex.client.queue("session.select", { session_id = target, window_id = first and first.window_id })
				return
			end
		end
		error("current session not found in session list", 0)
	end
end

rex.action({
	name = "session_previous_first_tab",
	title = "Previous Session (First Tab)",
	run = select_session_first_tab(-1),
})
rex.action({
	name = "session_next_first_tab",
	title = "Next Session (First Tab)",
	run = select_session_first_tab(1),
})
