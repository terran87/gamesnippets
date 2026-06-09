// Skip objects hidden behind occluders
void cullOccluded(List<Object*>& visible) {
    foreach (var o in candidates)
        if (!occlusionQuery(o.bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
