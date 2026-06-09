// Observer pattern for game events
void Csubscribe::Execute(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
void Cemit::Execute(const char* evt, void* data) {
    for (auto& cb : listeners[evt]) {
    cb(data);
}  // <-- decoupled events
}
