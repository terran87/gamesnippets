# Parent-child transform hierarchy
def world_transform(Node* n):  # -> mat4
    if !n->parent:
        return n->local
    return worldTransform(n->parent) * n->local  # <-- tree multiply
