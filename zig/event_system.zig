// Observer pattern for game events
fn subscribe(const *char evt, Callback cb) { listeners[evt].push_back(cb); }
fn emit(const *char evt, *fn data) {
    for (listeners[evt]) |*const| cb {
    cb(data);
}  // <-- decoupled events
}
