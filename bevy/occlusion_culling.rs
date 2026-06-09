// Skip objects hidden behind occluders
fn cullOccluded(Vec<Object*>& visible) {
    for (auto* o : candidates)
        if (!occlusionQuery(o.bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
