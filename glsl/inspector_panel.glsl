// Edit component fields in editor
// CPU-side technique — pseudo-code in shader comment form
// void inspector(Entity* e) {
//     for (auto* c : e->components)
//         for (auto& field : c->fields())
//             editField(field);  // <-- reflected properties
// }