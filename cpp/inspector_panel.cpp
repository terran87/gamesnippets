// Edit component fields in editor
void inspector(Entity* e) {
    for (auto* c : e->components)
        for (auto& field : c->fields())
            editField(field);  // <-- reflected properties
}
