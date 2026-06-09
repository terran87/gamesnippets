# Traverse portal graph for potentially visible sets
func portal_cull(Sector* from, Frustum f, std::set<Sector*>& out) -> void:
	for portal in from->portals:
		Frustum clipped = clipFrustum(f, portal)
		if (clipped.valid)
		portalCull(portal.target, clipped, out)  # <-- recursive PVS
