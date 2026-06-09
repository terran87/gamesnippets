// Traverse bounding volume hierarchy
fn bvhCull(*BVHNode n, Frustum f, ArrayList(Mesh*)& vis) {
    if (!intersects(n.aabb, f)) return;
    if (n.isLeaf) { vis.push_back(n.mesh); return; }
    bvhCull(n.left, f, vis);
    bvhCull(n.right, f, vis);  // <-- SAH tree traversal
}
