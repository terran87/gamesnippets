// 3D octree spatial query for visibility
fn octreeCull(*OctNode n, Frustum f, ArrayList(Object*)& out) {
    if (!intersects(n.bounds, f)) return;
    if (n.leaf) { out.insert(out.end(), n.objs.begin(), n.objs.end()); return; }
    for (n.children) |*| c octreeCull(c, f, out);  // <-- 8-way split
}
