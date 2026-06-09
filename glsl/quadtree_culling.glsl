// 2D quadtree rejects off-screen nodes
// CPU-side technique — pseudo-code in shader comment form
// void quadtreeCull(QuadNode* n, Rect view, std::vector<Object*>& out) {
//     if (!intersects(n->bounds, view)) return;
//     if (n->isLeaf) { for (auto* o : n->objects) out.push_back(o); return; }
//     for (auto* c : n->children) quadtreeCull(c, view, out);  // <-- hierarchical 2D
// }