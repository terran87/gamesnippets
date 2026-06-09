// Traverse portal graph for potentially visible sets
void portalCull(Sector* from, Frustum f, std::set<Sector*>& out) {
    foreach (var portal in from.portals) {
        Frustum clipped = clipFrustum(f, portal);
        if (clipped.valid)
            portalCull(portal.target, clipped, out);  // <-- recursive PVS
    }
}
