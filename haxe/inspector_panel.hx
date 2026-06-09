// Edit component fields in editor
function inspector(Entity* e) {
    for (auto* c : e.components)
        for (field in c.fields())
            editField(field);  // <-- reflected properties
}
