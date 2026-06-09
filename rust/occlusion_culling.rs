// Skip objects hidden behind occluders
fn cullOccluded(Vec<Object*>& visible) {
    for o in &candidates
        if (!occlusionQuery(o.bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
