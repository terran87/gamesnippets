// 3D octree spatial query for visibility
octreeCull :: proc(OctNode* n, Frustum f, [dynamic]Object*& out) {
    if (!intersects(n.bounds, f)) return;
    if (n.leaf) { out.insert(out.end(), n.objs.begin(), n.objs.end()); return; }
    for (auto* c : n.children) octreeCull(c, f, out);  // <-- 8-way split
}
