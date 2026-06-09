// Rebasing world when player moves far from origin
void Crebasing::Execute(Player& p, std::vector<Entity>& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3 offset = p.pos;
        p.pos = {0,0,0};
        for (auto& e : all) {
    e.pos -= offset;
}  // <-- precision fix
    }
}
