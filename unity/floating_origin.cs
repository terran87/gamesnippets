// Rebasing world when player moves far from origin
void rebasing(Player& p, List<Entity>& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3 offset = p.pos;
        p.pos = {0,0,0};
        foreach (var e in all) {
    e.pos -= offset;
}  // <-- precision fix
    }
}
