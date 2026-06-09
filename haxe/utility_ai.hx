// Pick action with highest utility score
Action* chooseAction(Agent& a) {
    Action* best = nullptr; Float score = -1;
    for (act in a.actions) {
        Float u = act.score(a);  // hunger, distance, etc.
        if (u > score) { score = u; best = &act; }  // <-- utility pick
    }
    return best;
}
