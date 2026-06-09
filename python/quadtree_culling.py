# 2D quadtree rejects off-screen nodes
def quadtree_cull(QuadNode* n, Rect view, std::vector<Object*>& out):
    if !intersects(n->bounds, view):
        if n->isLeaf:
                for (auto* o : n->objects) out.push_back(o); return
            for c in n->children:  # <-- hierarchical 2D
