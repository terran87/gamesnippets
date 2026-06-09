// Rebasing world when player moves far from origin
fn rebasing(Player& p, Vec<Entity>& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        vec3 offset = p.pos;
        p.pos = {0,0,0};
        for e in &mut all {
    e.pos -= offset;
}  // <-- precision fix
    }
}
