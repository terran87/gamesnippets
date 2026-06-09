# Edit component fields in editor
def inspector(Entity* e):
    for c in e->components:
        for field in c->fields(:
            editField(field)  # <-- reflected properties
