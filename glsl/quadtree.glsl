// 2D space subdivision
// CPU-side technique — pseudo-code in shader comment form
// void quadInsert(QuadNode* n, Entity* e) {
//     if (!contains(n->rect, e->pos)) return;
//     if (n->isLeaf && n->count < 4) { n->ents[n->count++] = e; return; }
//     split(n);
//     quadInsert(quadrant(n, e->pos), e);  // <-- NW/NE/SW/SE
// }