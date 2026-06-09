// Pick action with highest utility score
&mut Action chooseAction(&mut Agent a) {
    &mut Action best = null; f32 score = -1;
    for act in &mut a.actions {
        f32 u = act.score(a);  // hunger, distance, etc.
        if (u > score) { score = u; best = &act; }  // <-- utility pick
    }
    return best;
}
