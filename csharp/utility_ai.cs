// Pick action with highest utility score
Action chooseAction(ref Agent a) {
    Action best = null; float score = -1;
    foreach (var act in a.actions) {
        float u = act.score(a);  // hunger, distance, etc.
        if (u > score) { score = u; best = &act; }  // <-- utility pick
    }
    return best;
}
