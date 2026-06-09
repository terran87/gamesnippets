// 3D octree spatial query for visibility
// CPU-side technique — pseudo-code in shader comment form
// void octreeCull(OctNode* n, Frustum f, std::vector<Object*>& out) {
//     if (!intersects(n->bounds, f)) return;
//     if (n->leaf) { out.insert(out.end(), n->objs.begin(), n->objs.end()); return; }
//     for (auto* c : n->children) octreeCull(c, f, out);  // <-- 8-way split
// }