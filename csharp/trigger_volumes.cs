// Overlap fires events, no physical response
void checkTriggers(ref Player p) {
    foreach (var t in triggers) {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
