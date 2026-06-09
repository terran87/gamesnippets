-- Screen-space ortho UI layer
function draw_ui()
	for _, w in ipairs(widgets) do
		draw_rect(w.bounds, w.color, w.texture)  -- <-- HUD on top
	end
end
