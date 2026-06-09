// Bind actions to keys/buttons
// CPU-side technique — pseudo-code in shader comment form
// bool isActionPressed(const char* action) {
//     int key = bindings[action];  // "Jump" -> KEY_SPACE
//     return keys[key];  // <-- abstract input layer
// }