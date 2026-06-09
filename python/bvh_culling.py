# Traverse bounding volume hierarchy
def bvh_cull(BVHNode* n, Frustum f, std::vector<Mesh*>& vis):
    if !intersects(n->aabb, f):
        if n->isLeaf:
                vis.push_back(n->mesh); return
            bvhCull(n->left, f, vis)
            bvhCull(n->right, f, vis)  # <-- SAH tree traversal
