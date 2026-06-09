// Observer pattern for game events
fn subscribe(const &mut char evt, Callback cb) { listeners[evt].push_back(cb); }
fn emit(const &mut char evt, &mut fn data) {
    for cb in &mut listeners[evt] {
    cb(data);
}  // <-- decoupled events
}
