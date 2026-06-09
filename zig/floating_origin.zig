// Rebasing world when player moves far from origin
fn rebasing(Player& p, ArrayList(Entity)& all) {
    if (length(p.pos) > REBASE_THRESHOLD) {
        Vec3 offset = p.pos;
        p.pos = {0,0,0};
        for (all) |*const| e {
    e.pos -= offset;
}  // <-- precision fix
    }
}
