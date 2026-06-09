# 2D space subdivision
def quad_insert(QuadNode* n, Entity* e):
    if !contains(n->rect, e->pos):
        if n->isLeaf  and  n->count < 4:
                n->ents[n->count++] = e; return
            split(n)
            quadInsert(quadrant(n, e->pos), e)  # <-- NW/NE/SW/SE
