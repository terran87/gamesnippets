// Rebasing world when player moves far from origin
rebasing :: proc(Player& p, [dynamic]Entity& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3 offset = p.pos;
        p.pos = {0,0,0};
        for &e in all {
    e.pos -= offset;
}  // <-- precision fix
    }
}
