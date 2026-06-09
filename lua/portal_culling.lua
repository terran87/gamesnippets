-- Traverse portal graph for potentially visible sets
function portalCull(Sector* from, Frustum f, std::set<Sector*>& out) 
    for _, portal in ipairs(from->portals) 
        Frustum clipped = clipFrustum(f, portal);
        if (clipped.valid)
            portalCull(portal.target, clipped, out);  -- <-- recursive PVS
    
