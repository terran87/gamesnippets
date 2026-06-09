# 3D space subdivision for queries
def octree_insert(OctNode* n, Entity* e):
    if !contains(n->bounds, e->pos):
        if n->isLeaf  and  n->count < CAP:
                n->add(e); return
            subdivide(n)
            octreeInsert(childFor(n, e->pos), e)  # <-- 8 children
