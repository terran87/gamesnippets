# Pick action with highest utility score
def choose_action(Agent& a):  # -> Action*
    Action* best = nullptr; float score = -1
    for act in a.actions:
        float u = act.score(a)  # hunger, distance, etc.
        if u > score:  # <-- utility pick
                score = u; best = &act
        return best
