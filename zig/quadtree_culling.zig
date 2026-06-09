// 2D quadtree rejects off-screen nodes
fn quadtreeCull(*QuadNode n, Rect view, ArrayList(Object*)& out) {
    if (!intersects(n.bounds, view)) return;
    if (n.isLeaf) { for (n.objects) |*| o out.push_back(o); return; }
    for (n.children) |*| c quadtreeCull(c, view, out);  // <-- hierarchical 2D
}
