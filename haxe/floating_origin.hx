// Rebasing world when player moves far from origin
function rebasing(Player& p, Array<Entity>& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3 offset = p.pos;
        p.pos = {0,0,0};
        for (e in all) {
    e.pos -= offset;
}  // <-- precision fix
    }
}
