# Traverse portal graph for potentially visible sets
def portal_cull(Sector* from, Frustum f, std::set<Sector*>& out):
    for portal in from->portals:
        Frustum clipped = clipFrustum(f, portal)
        if clipped.valid:
            portalCull(portal.target, clipped, out)  # <-- recursive PVS
