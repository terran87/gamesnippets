// Overlap fires events, no physical response
fn checkTriggers(&mut Player p) {
    for t in &mut triggers {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
