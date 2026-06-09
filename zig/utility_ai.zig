// Pick action with highest utility score
*Action chooseAction(Agent& a) {
    *Action best = null; f32 score = -1;
    for (a.actions) |*const| act {
        f32 u = act.score(a);  // hunger, distance, etc.
        if (u > score) { score = u; best = &act; }  // <-- utility pick
    }
    return best;
}
