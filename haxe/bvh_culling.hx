// Traverse bounding volume hierarchy
function bvhCull(BVHNode* n, Frustum f, Array<Mesh*>& vis) {
    if (!intersects(n.aabb, f)) return;
    if (n.isLeaf) { vis.push_back(n.mesh); return; }
    bvhCull(n.left, f, vis);
    bvhCull(n.right, f, vis);  // <-- SAH tree traversal
}
