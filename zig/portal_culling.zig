// Traverse portal graph for potentially visible sets
fn portalCull(*Sector from, Frustum f, std::set<Sector*>& out) {
    for (from.portals) |*const| portal {
        Frustum clipped = clipFrustum(f, portal);
        if (clipped.valid)
            portalCull(portal.target, clipped, out);  // <-- recursive PVS
    }
}
