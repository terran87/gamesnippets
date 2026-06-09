// Edit component fields in editor
fn inspector(*Entity e) {
    for (e.components) |*| c
        for (c.fields() |*const| field)
            editField(field);  // <-- reflected properties
}
