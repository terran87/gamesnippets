// ECS-style component iteration (CryEngine)
void MoveSystem::Execute(float dt) {
    for (auto& p : positions)
        p.x += vel.x * dt;  // <-- systems iterate components
}
