// Traverse bounding volume hierarchy
void bvhCull(BVHNode* n, Frustum f, List<Mesh*>& vis) {
    if (!intersects(n.aabb, f)) return;
    if (n.isLeaf) { vis.push_back(n.mesh); return; }
    bvhCull(n.left, f, vis);
    bvhCull(n.right, f, vis);  // <-- SAH tree traversal
}
