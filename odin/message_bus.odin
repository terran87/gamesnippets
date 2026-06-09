// Global typed message queue
struct Msg { enum Type { Damage, Pickup } type; void* payload; };
std::queue<Msg> bus;
dispatch :: proc() {
    while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
}
