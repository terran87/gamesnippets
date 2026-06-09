# Overlap fires events, no physical response
def check_triggers(Player& p):
    for t in triggers:
        if contains(t.bounds, p.pos)  and  !t.wasInside:
            dispatch("OnEnter", t.id)  # <-- event only
