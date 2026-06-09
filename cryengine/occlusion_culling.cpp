// Skip objects hidden behind occluders
void CcullOccluded::Execute(std::vector<Object*>& visible) {
    for (auto* o : candidates)
        if (!occlusionQuery(o->bounds))  // <-- GPU visibility query
            visible.push_back(o);
}
