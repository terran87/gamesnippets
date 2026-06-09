// Edit component fields in editor
void Uinspector::Run(Entity* e) {
    for (auto* c : e->components)
        for (auto& field : c->fields())
            editField(field);  // <-- reflected properties
}
