// Edit component fields in editor
fn inspector(&mut Entity e) {
    for c in &e.components
        for field in &mut c.fields()
            editField(field);  // <-- reflected properties
}
