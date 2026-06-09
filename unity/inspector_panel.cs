// Edit component fields in editor
void inspector(Entity* e) {
    for (auto* c : e.components)
        foreach (var field in c.fields())
            editField(field);  // <-- reflected properties
}
