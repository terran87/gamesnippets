// Observer pattern for game events
subscribe :: proc(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
emit :: proc(const char* evt, void* data) {
    for &cb in listeners[evt] {
    cb(data);
}  // <-- decoupled events
}
