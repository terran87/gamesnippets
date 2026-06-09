// Edit component fields in editor
void inspector(Entity e) {
    foreach (var c in e.components)
        foreach (var field in c.fields())
            editField(field);  // <-- reflected properties
}
