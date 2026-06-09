# Observer pattern for game events
func subscribe(const char* evt, Callback cb) { listeners[evt].push_back(cb); }) -> void:
	func emit(const char* evt, void* data) -> void:
		for cb in listeners[evt]:  # <-- decoupled events
