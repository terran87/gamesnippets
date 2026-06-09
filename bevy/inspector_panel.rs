// Edit component fields in editor
fn inspector(Entity* e) {
    for (auto* c : e.components)
        for field in &mut c.fields()
            editField(field);  // <-- reflected properties
}
