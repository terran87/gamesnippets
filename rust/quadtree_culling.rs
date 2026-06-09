// 2D quadtree rejects off-screen nodes
fn quadtreeCull(&mut QuadNode n, Rect view, Vec<Object*>& out) {
    if (!intersects(n.bounds, view)) return;
    if (n.isLeaf) { for o in &n.objects out.push_back(o); return; }
    for c in &n.children quadtreeCull(c, view, out);  // <-- hierarchical 2D
}
