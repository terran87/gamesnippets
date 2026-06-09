// Global typed message queue
// CPU-side technique — pseudo-code in shader comment form
// struct Msg { enum Type { Damage, Pickup } type; void* payload; };
// std::queue<Msg> bus;
// void dispatch() {
//     while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
// }