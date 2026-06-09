// Observer pattern for game events
void subscribe(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
void emit(const char* evt, void* data) {
    foreach (var cb in listeners[evt]) {
    cb(data);
}  // <-- decoupled events
}
