# Edit component fields in editor
func inspector(Entity* e) -> void:
	for (auto* c : e->components)
	for field in c->fields(:
		editField(field)  # <-- reflected properties
