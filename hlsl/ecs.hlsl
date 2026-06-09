// Entity Component System — data-oriented
// CPU-side — pseudo HLSL comment form
// using Entity = uint32_t;
// struct Position { float x, y, z; };
// std::vector<Position> positions;
// void moveSystem(float dt) {
//     for (auto& p : positions) p.x += vel.x * dt;  // <-- systems iterate components
// }
