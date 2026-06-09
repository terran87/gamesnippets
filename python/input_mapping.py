# Bind actions to keys/buttons
def is_action_pressed(const char* action):  # -> bool
    int key = bindings[action]  # "Jump" -> KEY_SPACE
    return keys[key]  # <-- abstract input layer
