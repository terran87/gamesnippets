// Skip objects hidden behind occluders
function cullOccluded(Array<Object*>& visible) {
    for (auto* o : candidates)
        if (!occlusionQuery(o.bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
