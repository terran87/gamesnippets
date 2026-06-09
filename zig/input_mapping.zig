// Bind actions to keys/buttons
bool isActionPressed(const *char action) {
    i32 key = bindings[action];  // "Jump" . KEY_SPACE
    return keys[key];  // <-- abstract input layer
}
