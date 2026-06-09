// Global typed message queue
struct Msg { enum Type { Damage, Pickup } type; void payload; };
Queue<Msg> bus;
void dispatch() {
    while (!bus.empty()) { auto m = bus.front(); bus.pop(); handlers[m.type](m); }  // <-- bus
}
