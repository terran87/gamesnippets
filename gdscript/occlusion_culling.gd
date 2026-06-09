# Skip objects hidden behind occluders
func cull_occluded(std::vector<Object*>& visible) -> void:
	for (auto* o : candidates)
	if (!occlusionQuery(o->bounds))  # <-- GPU visibility query
	visible.push_back(o)
