// Global typed message queue
struct Msg { enum Type { Damage, Pickup } type; fn* payload; };
std::queue<Msg> bus;
fn dispatch() {
    while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
}
