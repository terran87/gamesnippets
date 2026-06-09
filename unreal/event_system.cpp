// Observer pattern for game events
void Usubscribe::Run(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
void Uemit::Run(const char* evt, void* data) {
    for (auto& cb : listeners[evt]) {
    cb(data);
}  // <-- decoupled events
}
