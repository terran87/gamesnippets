// Overlap fires events, no physical response
checkTriggers :: proc(Player& p) {
    for &t in triggers {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
