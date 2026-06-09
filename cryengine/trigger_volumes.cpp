// Overlap fires events, no physical response
void CcheckTriggers::Execute(Player& p) {
    for (auto& t : triggers) {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
