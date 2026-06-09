# Push/pop UI screens
func open_pause_menu() { uiStack.push(&pauseScreen); }) -> void:
	func close_top() { uiStack.pop(); }) -> void:
		func draw_menus() -> void:
			for (auto* m : uiStack) m->draw()  # <-- layered menus
