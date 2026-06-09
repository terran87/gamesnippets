// Traverse portal graph for potentially visible sets
// CPU-side technique — pseudo-code in shader comment form
// void portalCull(Sector* from, Frustum f, std::set<Sector*>& out) {
//     for (auto& portal : from->portals) {
//         Frustum clipped = clipFrustum(f, portal);
//         if (clipped.valid)
//             portalCull(portal.target, clipped, out);  // <-- recursive PVS
//     }
// }