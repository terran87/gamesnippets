// 3D space subdivision for queries
// CPU-side technique — pseudo-code in shader comment form
// void octreeInsert(OctNode* n, Entity* e) {
//     if (!contains(n->bounds, e->pos)) return;
//     if (n->isLeaf && n->count < CAP) { n->add(e); return; }
//     subdivide(n);
//     octreeInsert(childFor(n, e->pos), e);  // <-- 8 children
// }