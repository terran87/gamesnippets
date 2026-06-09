// Overlap fires events, no physical response
void UcheckTriggers::Run(Player& p) {
    for (auto& t : triggers) {
        if (contains(t.bounds, p.pos) && !t.wasInside)
            dispatch("OnEnter", t.id);
}  // <-- event only
}
