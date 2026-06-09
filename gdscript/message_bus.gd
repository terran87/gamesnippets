# Global typed message queue
class Msg { enum Type { Damage, Pickup } type; void* payload; }:
	std::queue<Msg> bus
	func dispatch() -> void:
		while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  # <-- bus
