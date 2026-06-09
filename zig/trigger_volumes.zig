// Overlap fires events, no physical response
fn checkTriggers(Player& p) {
    for (triggers) |*const| t {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
