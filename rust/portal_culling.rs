// Traverse portal graph for potentially visible sets
fn portalCull(&mut Sector from, Frustum f, HashSet<Sector*>& out) {
    for portal in &mut from.portals {
        Frustum clipped = clipFrustum(f, portal);
        if (clipped.valid)
            portalCull(portal.target, clipped, out);  // <-- recursive PVS
    }
}
