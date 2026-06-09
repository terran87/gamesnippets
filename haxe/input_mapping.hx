// Bind actions to keys/buttons
Bool isActionPressed(const char* action) {
    Int key = bindings[action];  // "Jump" . KEY_SPACE
    return keys[key];  // <-- abstract input layer
}
