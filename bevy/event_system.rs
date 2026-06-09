// Observer pattern for game events
fn subscribe(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
fn emit(const char* evt, fn* data) {
    for cb in &mut listeners[evt] {
    cb(data);
}  // <-- decoupled events
}
