# 2D space subdivision
func quad_insert(QuadNode* n, Entity* e) -> void:
	if (!contains(n->rect, e->pos)) return
	if (n->isLeaf && n->count < 4) { n->ents[n->count++] = e; return; }
	split(n)
	quadInsert(quadrant(n, e->pos), e)  # <-- NW/NE/SW/SE
