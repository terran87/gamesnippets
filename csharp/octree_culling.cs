// 3D octree spatial query for visibility
void octreeCull(OctNode n, Frustum f, List<Object*>& out) {
    if (!intersects(n.bounds, f)) return;
    if (n.leaf) { out.insert(out.end(), n.objs.begin(), n.objs.end()); return; }
    foreach (var c in n.children) octreeCull(c, f, out);  // <-- 8-way split
}
