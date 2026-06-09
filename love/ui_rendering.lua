-- Screen-space ortho UI layer (LÖVE)
function draw_ui()
	love.graphics.origin()
	for _, w in ipairs(widgets) do
		love.graphics.setColor(w.color)
		love.graphics.draw(w.texture, w.bounds.x, w.bounds.y)  -- <-- HUD on top
	end
end
