// Skip objects hidden behind occluders
fn cullOccluded(ArrayList(Object*)& visible) {
    for (candidates) |*| o
        if (!occlusionQuery(o.bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
