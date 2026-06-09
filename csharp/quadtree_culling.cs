// 2D quadtree rejects off-screen nodes
void quadtreeCull(QuadNode n, Rect view, List<Object*>& out) {
    if (!intersects(n.bounds, view)) return;
    if (n.isLeaf) { foreach (var o in n.objects) out.push_back(o); return; }
    foreach (var c in n.children) quadtreeCull(c, view, out);  // <-- hierarchical 2D
}
