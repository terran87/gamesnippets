# 3D octree spatial query for visibility
def octree_cull(OctNode* n, Frustum f, std::vector<Object*>& out):
    if !intersects(n->bounds, f):
        if n->leaf:
                out.insert(out.end(), n->objs.begin(), n->objs.end()); return
            for c in n->children:  # <-- 8-way split
