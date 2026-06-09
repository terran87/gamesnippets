// Traverse portal graph for potentially visible sets
void CportalCull::Execute(Sector* from, Frustum f, std::set<Sector*>& out) {
    for (auto& portal : from->portals) {
        Frustum clipped = clipFrustum(f, portal);
        if (clipped.valid)
            portalCull(portal.target, clipped, out);  // <-- recursive PVS
    }
}
