# Skip objects hidden behind occluders
def cull_occluded(std::vector<Object*>& visible):
    for o in candidates:
        if !occlusionQuery(o->bounds):  # <-- GPU visibility query
            visible.push_back(o)
