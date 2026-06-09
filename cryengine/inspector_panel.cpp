// Edit component fields in editor
void Cinspector::Execute(Entity* e) {
    for (auto* c : e->components)
        for (auto& field : c->fields())
            editField(field);  // <-- reflected properties
}
