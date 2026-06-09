# Entity Component System — data-oriented
# using Entity = uint32_t
class Position { float x, y, z; }:
	std::vector<Position> positions
	func move_system(float dt) -> void:
		for p in positions:  # <-- systems iterate components
