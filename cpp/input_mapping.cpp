// Bind actions to keys/buttons
bool isActionPressed(const char* action) {
    int key = bindings[action];  // "Jump" -> KEY_SPACE
    return keys[key];  // <-- abstract input layer
}
