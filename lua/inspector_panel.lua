-- Edit component fields in editor
function inspector(Entity* e) 
    for (auto* c : e->components)
        for _, field in ipairs(c->fields())
            editField(field);  -- <-- reflected properties
