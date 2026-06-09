# Entity Component System — data-oriented
# using Entity = uint32_t
class Position:
    std::vector<Position> positions
    def move_system(float dt):
        for p in positions:  # <-- systems iterate components
