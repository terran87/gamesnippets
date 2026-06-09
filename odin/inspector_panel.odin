// Edit component fields in editor
inspector :: proc(Entity* e) {
    for (auto* c : e.components)
        for &field in c.fields()
            editField(field);  // <-- reflected properties
}
