// Observer pattern for game events
// CPU-side technique — pseudo-code in shader comment form
// void subscribe(const char* evt, Callback cb) { listeners[evt].push_back(cb); }
// void emit(const char* evt, void* data) {
//     for (auto& cb : listeners[evt]) {
//     cb(data);
// }  // <-- decoupled events
// }