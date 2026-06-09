// Pick action with highest utility score
Action* chooseAction(Agent& a) {
    Action* best = nullptr; f32 score = -1;
    for act in &mut a.actions {
        f32 u = act.score(a);  // hunger, distance, etc.
        if (u > score) { score = u; best = &act; }  // <-- utility pick
    }
    return best;
}
